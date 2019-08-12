From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.6.1 -> unstable-2019-08-13
Date: Mon, 12 Aug 2019 03:38:06 +0000
Message-ID: <66469.rc312773596@nixpkgs.nixlore.dev>
In-Reply-To: <66469.rc312772565@nixpkgs.nixlore.dev>
References: <66469@nixpkgs.nixlore.dev> <66469.rc312772565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66469#discussion_r312773596
X-GitHub-Login: emilazy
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

https://github.com/NixOS/nixpkgs/issues/51907 seems related and suggests that it might be best to stick with `gcc-arm-embedded` here for targetting bare metal.
