
FROM php:8.3-apache

# Install dependency sistem
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    libicu-dev \
    libonig-dev \
    && docker-php-ext-configure gd \
        --with-freetype \
        --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" \
        pdo_mysql \
        bcmath \
        mbstring \
        exif \
        pcntl \
        gd \
        zip \
        opcache \
        intl \
    && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Copy konfigurasi Apache
COPY docker/apache-config.conf \
    /etc/apache2/sites-available/000-default.conf

# Direktori Laravel
WORKDIR /var/www/html

EXPOSE 80

# ===========NOTES===========:
# FROM php:8.3-apache: menggunakan PHP 8.3 dengan Apache.
# RUN: menginstal library dan ekstensi PHP.
# pdo_mysql: koneksi ke MySQL.
# mbstring: pemrosesan string.
# gd: pemrosesan gambar.
# bcmath: operasi matematika.
# COPY: mengambil Composer dari image resmi Composer.
# WORKDIR: menentukan direktori aplikasi Laravel.
