From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Sun, 16 Feb 2020 11:59:41 +0000
Message-ID: <80191.rc379897677@nixpkgs.nixlore.dev>
In-Reply-To: <80191.rc379882074@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev> <80191.rc379882074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#discussion_r379897677
X-GitHub-Login: veprbl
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

The install_name needs to point to the full path to the final library location. Perhaps, the library got moved as a result of 8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b so the line
https://github.com/NixOS/nixpkgs/blob/82945f364faa580a7c701c83d9c6c5cc9b7ef2fe/pkgs/development/libraries/lmdb/default.nix#L26
needs to be updated to reflect the move.
