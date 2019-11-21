From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Thu, 21 Nov 2019 13:06:01 +0000
Message-ID: <73151.rc349073054@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc349033966@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc349033966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r349073054
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -61,28 +63,37 @@ let
> [...]
> +  , pearSupport ? (config.php.pear or true) && (libxml2Support)
>    }:
>  
>      let
> -      mysqlBuildInputs = optional (!mysqlndSupport) libmysqlclient;
>        libmcrypt' = libmcrypt.override { disablePosixThreads = true; };
> +      pear-nozlib = fetchurl {
> +        url = "https://pear.php.net/install-pear-nozlib.phar";

How is it possible to leave a temporary variant? If something changes, we will fix it later.
