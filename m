From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/httpd: fix broken PHP extensions
Date: Fri, 17 Apr 2020 12:03:25 +0000
Message-ID: <85402.rc410177463@nixpkgs.nixlore.dev>
In-Reply-To: <85402@nixpkgs.nixlore.dev>
References: <85402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85402#discussion_r410177463
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -186,14 +186,15 @@ let
> [...]
> +          php-with-extensions = symlinkJoin {
>              name = "php-with-extensions-${version}";
>              inherit (php) version;
>              nativeBuildInputs = [ makeWrapper ];
>              passthru = {
>                inherit buildEnv withExtensions enabledExtensions;
>                inherit (php-packages) packages extensions;
> +              customConfig = "${php-with-extensions}/lib/custom-php.ini";

I'm not a big fan of `customConfig` as a name for this and I think the file should probably be renamed too. That said, I think it's a nice addition that I would like to see, but could we do it in or after #85026? It would likely be a lot of work trying to rebase it on top of this, seeing how big the changes are in it..
