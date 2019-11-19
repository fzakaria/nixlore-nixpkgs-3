From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 11:43:04 +0000
Message-ID: <73151.rc347876736@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc347748862@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc347748862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347876736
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

> > You could try to fetchurl `https://github.com/php/php-src/archive/php-${version}.tar.gz` instead. It may yield a different result and you probably need to change the hash to get this different result.
> 
> That URL is what `fetchFromGitHub` uses internally.

Oh, yeah. I just went to a release and copied the link and injected version variable there. But seems like they don't upload the tarballs there themselfs. Which makes me conclude that we should avoid them.

> Builded with this option - "--without-pear". Update?

I don't think we want to change that. I don't know how much pear is used nowadays? Anyone knows this? Because if it's not used, we can probably drop it. But not for this reason.
