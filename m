From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: Use their crosscompilation support correctly
Date: Sun, 03 Nov 2019 16:29:17 +0000
Message-ID: <72694.rc341860375@nixpkgs.nixlore.dev>
In-Reply-To: <72694.patch.7cacaea1db76@nixpkgs.nixlore.dev>
References: <72694@nixpkgs.nixlore.dev> <72694.patch.7cacaea1db76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72694#discussion_r341860375
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
> @@ -15,14 +17,9 @@ stdenv.mkDerivation rec {
> [...]
> -    "AS=${stdenv.cc.targetPrefix}as"
> -    "LD=${stdenv.cc.targetPrefix}ld"
> -    "AR=${stdenv.cc.targetPrefix}ar"
> -    "RANLIB=${stdenv.cc.targetPrefix}ranlib"
> -    "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
> -  ] ++ stdenv.lib.optional stdenv.isAarch32 "ARCH=arm"
> -    ++ stdenv.lib.optional stdenv.isAarch64 "ARCH=aarch64";
> +    "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc"

We mostly assume that the "build" machine's compiler (HOSTCC to gnu-efi) is just "cc", but perhaps we shouldn't in some more complicated instances. /cc @Ericson2314
