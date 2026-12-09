FROM debian:stable-slim
RUN apt-get update && apt-get install -y --no-install-recommends gcc libc6-dev libcrypt-dev \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY whispr.c ./
RUN gcc -O2 -o whispr whispr.c -lcrypt
CMD ["./whispr"]
