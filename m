From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Fri, 03 Apr 2020 17:05:14 +0000
Message-ID: <83605.rc403152575@nixpkgs.nixlore.dev>
In-Reply-To: <83605.rc402792236@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev> <83605.rc402792236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#discussion_r403152575
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,11 +383,20 @@ stdenv.mkDerivation ({
> [...]
>  
> -    for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
> -      for lib in "$d/"*.{dylib,so}; do
> -        ln -s "$lib" "$dynamicLinksDir"
> +    listDynamicLinks () {
> +      for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
> +        for lib in "$d/"*.{dylib,so} ; do
> +          if [ -f "$lib" ] ; then

Mmm, I see -- because there are no files matching `somedir/*.dylib`?

Hmm, but this bit of code has always been this way -- in fact it's only since February in 019e86fde that it mentions `.so` at all, and before that it was only `.dylib`:
```diff
     for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
-      for lib in "$d/"*.dylib; do
+      for lib in "$d/"*.{dylib,so}; do
         ln -s "$lib" "$dynamicLinksDir"
```

This change should be a separate commit, in any event. Probably deserves some separate debugging and discussion, too. It sounds like an independent issue from the collision issue.
