From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/httpd: fix broken PHP extensions
Date: Fri, 17 Apr 2020 12:31:05 +0000
Message-ID: <85402.rc410190347@nixpkgs.nixlore.dev>
In-Reply-To: <85402.rc410177463@nixpkgs.nixlore.dev>
References: <85402@nixpkgs.nixlore.dev> <85402.rc410177463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85402#discussion_r410190347
X-GitHub-Login: jtojnar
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

Yeah, I did not like it either but wanted to keep the change minimal. I guess we could hardcode the path to the ini file in the httpd module for now to quickly unbreak this and switch it to `passthru` in #85026.
