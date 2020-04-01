From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 16:42:00 +0000
Message-ID: <83896.rc401756623@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.5ace72cd6c0b@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.5ace72cd6c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401756623
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -6,27 +6,27 @@ let
> [...]
> +      bcmath calendar curl exif ftp filter gd gettext gmp intl json ldap
> +      mysqlnd opcache openssl pcntl pdo pdo_mysql pdo_odbc pdo_pgsql
> +      pdo_sqlite pgsql readline session soap sodium sqlite3 zip zlib mbstring
> +      posix ctype dom simplexml xmlreader xmlwriter pp.apcu
> +      pp.redis pp.memcached pp.imagick
> +    ];
> +    extraConfig = phpOptionsStr;
> +  };

Have you confirmed that this config is actually taken into account by phpfpm entirely? The module adds another `-c php.ini` in the systemd-unit which IIRC overrides changes from `php.buildEnv`:

https://github.com/NixOS/nixpkgs/blob/24d456a48daccf1f8b179c53d92ed3c2c3bc47b4/nixos/modules/services/web-servers/phpfpm/default.nix#L276
