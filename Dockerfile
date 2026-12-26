FROM python:3.11
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg && rm -rf /var/lib/apt/lists/*
ENV PYTHONUNBUFFERED=1
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD exec highrise bot:Bot "${ROOM_ID:?Set the ROOM_ID variable}" "${API_TOKEN:?Set the API_TOKEN variable}"
