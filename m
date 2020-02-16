From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Sun, 16 Feb 2020 10:28:31 +0000
Message-ID: <80191.rc379892326@nixpkgs.nixlore.dev>
In-Reply-To: <80191.rc379882074@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev> <80191.rc379882074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#discussion_r379892326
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

Turns out the liblmdb `.so` suffix was specified [manually](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/lmdb/default.nix#L26) in 84bd2f4ab04b8b53718db6b5ba208a62ae083941 over two years ago.
I still do not understand why 8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b from a couple of weeks ago should trigger a breakage though.
