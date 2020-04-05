From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Sun, 05 Apr 2020 14:59:16 +0000
Message-ID: <83896.rc403713399@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc403502861@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc403502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r403713399
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -6,27 +6,27 @@ let
> [...]
> -  phpPackages = pkgs.php73Packages;
> +  phpPackage = pkgs.php74.buildEnv {
> +    exts = pp: with pp; [
> +      bcmath calendar curl exif ftp filter gd gettext gmp intl json ldap
> +      mysqlnd opcache openssl pcntl pdo pdo_mysql pdo_odbc pdo_pgsql
> +      pdo_sqlite pgsql readline session soap sodium sqlite3 zip zlib mbstring
> +      posix ctype dom simplexml xmlreader xmlwriter
> +      apcu redis memcached imagick

I've added an `enabledExtensions` attribute and documentation about its use. I think this should be passed as an additional argument to `withExtensions` and `buildEnv.extensions`, optimally, but that would need much more work and this should suffice for now.
