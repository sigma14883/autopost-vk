# Базовый образ с Python
FROM python:3.11-slim

# Системные зависимости (нужны для moviepy/ffmpeg и Pillow)
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# Установка рабочей директории внутри контейнера
WORKDIR /app

# Копирование файла requirements.txt для установки зависимостей
COPY requirements.txt .

# Установка зависимостей
RUN pip install --no-cache-dir -r requirements.txt

# Копирование файлов приложения (main.py, comment.py — без .env/data.txt благодаря .dockerignore)
COPY ./main/ .

# Папка для временных файлов из Telegram
RUN mkdir -p /app/files

# Команда для запуска приложения
CMD ["python", "main.py"]
