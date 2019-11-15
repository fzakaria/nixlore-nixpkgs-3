From: "aragon999" <aragon999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Fri, 15 Nov 2019 19:31:33 +0000
Message-ID: <73151.rc346978253@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc344490061@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc344490061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r346978253
X-GitHub-Login: aragon999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -227,7 +229,10 @@ let
>        '';
>  
>        src = fetchurl {
> -        url = "https://www.php.net/distributions/php-${version}.tar.bz2";
> +        url = [
> +          "https://downloads.php.net/~derick/php-${version}.tar.xz"

You could also use: `https://github.com/php/php-src/archive/php-${version}.tar.gz` 
https://github.com/php/php-src/releases
