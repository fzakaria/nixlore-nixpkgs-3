From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 11:15:05 +0000
Message-ID: <73151.rc347865318@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc347748862@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc347748862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347865318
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

Builded with this option - "--without-pear". Update?
