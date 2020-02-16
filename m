From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Sun, 16 Feb 2020 22:08:18 +0000
Message-ID: <80191.rc379937704@nixpkgs.nixlore.dev>
In-Reply-To: <80191.rc379882074@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev> <80191.rc379882074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#discussion_r379937704
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -384,7 +384,7 @@ stdenv.mkDerivation ({
>      done
>  
>      for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
> -      for lib in "$d/"*.dylib; do
> +      for lib in "$d/"*.{dylib,so}; do

Good thought @veprbl - I've looked, and to the best of my understanding, this isn't the diagnosis. Both working and broken builds end up depending on the exact same LMDB C package (same SHA) where `otool -L` does indeed show the full path to the final library location.
