From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Fri, 03 Apr 2020 07:39:49 +0000
Message-ID: <83605.rc402792236@nixpkgs.nixlore.dev>
In-Reply-To: <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev> <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#discussion_r402792236
X-GitHub-Login: junjihashimoto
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

When we use linux, lib includes not only actual filenames but also `*.dylib`.
This `[ -f "$lib" ]` is used to delete `*.dylib`.
