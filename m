From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 07:26:55 +0000
Message-ID: <73151.rc347764405@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc347748862@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc347748862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347764405
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -227,7 +246,10 @@ let
>        '';
>  
>        src = fetchurl {
> -        url = "https://www.php.net/distributions/php-${version}.tar.bz2";
> +        urls = [
> +          "https://www.php.net/distributions/php-${version}.tar.bz2"
> +          "https://downloads.php.net/~derick/php-${version}.tar.bz2"

With fetchFromGitHub error installPhase
```
Installing PEAR environment:      /nix/store/6m1p2hqbff6h863gxgclms3jfydx47hz-php-7.2.24/lib/php/

Warning: fopen(): php_network_getaddresses: getaddrinfo failed: Name or service not known in /build/source/pear/fetch.php on line 66

Warning: fopen(https://pear.php.net/install-pear-nozlib.phar): failed to open stream: php_network_getaddresses: getaddrinfo failed: Name or service not known in /build/source/pear/fetch.php on line 66

Error..
fopen(https://pear.php.net/install-pear-nozlib.phar): failed to open stream: php_network_getaddresses: getaddrinfo failed: Name or service not known
make: *** [Makefile:512: install-pear] Error 1
```
