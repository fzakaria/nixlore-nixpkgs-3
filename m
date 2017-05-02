From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Tue, 02 May 2017 05:44:48 +0000
Message-ID: <25414.rc114251682@nixpkgs.nixlore.dev>
In-Reply-To: <25414.rc114248772@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev> <25414.rc114248772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#discussion_r114251682
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogpile.cache/default.nix b/pkgs/development/python-modules/dogpile.cache/default.nix
> @@ -13,12 +13,12 @@ buildPythonPackage rec {
> [...]
> -  buildInputs = [ pytest ];
> +  buildInputs = [ pytest pytestcov mock Mako ];
>  
>    meta = with stdenv.lib; {
>      description = "A caching front-end based on the Dogpile lock";
>      homepage = http://bitbucket.org/zzzeek/dogpile.cache;
> -    platforms = platforms.linux; # Can only test linux
> +    platforms = platforms.unix;

Ah, that's why it wasn't there before. The previous update added `platforms.linux`
