From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: Use their crosscompilation support correctly
Date: Sun, 03 Nov 2019 20:13:48 +0000
Message-ID: <72694.rc341870026@nixpkgs.nixlore.dev>
In-Reply-To: <72694.rc341860375@nixpkgs.nixlore.dev>
References: <72694@nixpkgs.nixlore.dev> <72694.rc341860375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72694#discussion_r341870026
X-GitHub-Login: Ericson2314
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

@matthewbauer Yeah I think it's just more consistent to never assume, anything. Also, I am tempted to do less concrete arch processing and do `build-cc` `cc` `target-cc`, once we can get rid of the infix salt :D.
