From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sat, 01 Oct 2016 17:49:02 +0000
Message-ID: <19139.rc81454882@nixpkgs.nixlore.dev>
In-Reply-To: <19139.patch.fe0c14e1ce7f@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev> <19139.patch.fe0c14e1ce7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#discussion_r81454882
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -228,6 +232,7 @@ let
>          pdo_mysqlSupport = config.php.pdo_mysql or true;
>          libxml2Support = config.php.libxml2 or true;
>          apxs2Support = config.php.apxs2 or (!stdenv.isDarwin);
> +        embedSupport = config.php.embed or false;

Maybe this could be `true` as default so there would be no need for another top-level php attribute?
