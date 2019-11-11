From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Mon, 11 Nov 2019 07:06:03 +0000
Message-ID: <73151.rc344579783@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc344490061@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc344490061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r344579783
X-GitHub-Login: etu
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

It is, they don't release the source tarballs in the standard location for betas or RCs.
