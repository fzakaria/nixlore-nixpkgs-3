From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sat, 22 Oct 2016 06:51:47 +0000
Message-ID: <19139.rc84571631@nixpkgs.nixlore.dev>
In-Reply-To: <19139.rc81454882@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev> <19139.rc81454882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#discussion_r84571631
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -228,6 +232,7 @@ let
>          pdo_mysqlSupport = config.php.pdo_mysql or true;
>          libxml2Support = config.php.libxml2 or true;
>          apxs2Support = config.php.apxs2 or (!stdenv.isDarwin);
> +        embedSupport = config.php.embed or false;

Could assure with an assert, that either one or the other option is used? You could also add one option which is either set either to apxs2 or embed.
