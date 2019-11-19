From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 08:57:43 +0000
Message-ID: <73151.rc347797884@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc347748862@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc347748862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347797884
X-GitHub-Login: etu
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

Well then... Looks like we can't build releases from github that easily :disappointed:

Otherwise that would have been a nice way to get RC's and regular releases in without having several sources.
