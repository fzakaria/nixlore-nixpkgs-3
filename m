From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Sun, 16 Feb 2020 09:16:03 +0000
Message-ID: <80191.rc379887816@nixpkgs.nixlore.dev>
In-Reply-To: <80191.rc379882074@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev> <80191.rc379882074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#discussion_r379887816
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

Thanks for the review @FRidh! Just to clarify, you're suggesting it should be this:
```
- for lib in "$d/"*.dylib; do
+ for lib in "$d/"*{${stdenv.hostPlatform.extensions.sharedLibrary},.so}; do
```
right? Or maybe a bit clearer like this:
```
- for lib in "$d/"*.dylib; do
+ for lib in "$d/"*${stdenv.hostPlatform.extensions.sharedLibrary} "$d/"*.so; do
```
I'm happy to do either of these, but to my eyes this makes the code more obfuscated. This whole section of code is intensely Darwin-specific, and the code has to know about both `.so` and `.dylib`, so there's no generality gained.

So can I just check that this is what you think would be an improvement? If so I'll happily re-test and push.
