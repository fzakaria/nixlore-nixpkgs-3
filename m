From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.6.1 -> unstable-2019-08-13
Date: Mon, 12 Aug 2019 03:23:28 +0000
Message-ID: <66469.rc312772565@nixpkgs.nixlore.dev>
In-Reply-To: <66469.patch.d792c84f3516@nixpkgs.nixlore.dev>
References: <66469@nixpkgs.nixlore.dev> <66469.patch.d792c84f3516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66469#discussion_r312772565
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9095,11 +9095,7 @@ in
>    bison = bison3;
>    yacc = bison; # TODO: move to aliases.nix
>  
> -  blackmagic = callPackage ../development/tools/misc/blackmagic {
> -    stdenv = gcc6Stdenv;
> -    gcc-arm-embedded = pkgsCross.arm-embedded.buildPackages.gcc;
> -    binutils-arm-embedded = pkgsCross.arm-embedded.buildPackages.binutils;

This was added in https://github.com/NixOS/nixpkgs/pull/48286 and judging from that change I think we should preserve this, though we don't need `binutils-arm-embedded`?
