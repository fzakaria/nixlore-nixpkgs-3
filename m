From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Thu, 21 Nov 2019 11:38:12 +0000
Message-ID: <73151.rc349036797@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc349033966@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc349033966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r349036797
X-GitHub-Login: etu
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

@Izorkin That's why I think we should ditch the idea to not use the official tarballs because of this missing file.

That was a suggestion in hope that they would be the same. Then it showed, they wasn't the same. And I think we should have abandoned the idea to fetch from github there.

Like I mentioned in this comment: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347797884
