From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Sun, 16 Feb 2020 07:39:38 +0000
Message-ID: <80191.rc379882074@nixpkgs.nixlore.dev>
In-Reply-To: <80191.patch.8c58c44aaed3@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev> <80191.patch.8c58c44aaed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#discussion_r379882074
X-GitHub-Login: FRidh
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

${stdenv.hostPlatform.extensions.sharedLibrary}
