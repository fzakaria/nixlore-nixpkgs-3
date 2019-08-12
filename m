From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.6.1 -> unstable-2019-08-13
Date: Mon, 12 Aug 2019 03:36:28 +0000
Message-ID: <66469.rc312773466@nixpkgs.nixlore.dev>
In-Reply-To: <66469.rc312772565@nixpkgs.nixlore.dev>
References: <66469@nixpkgs.nixlore.dev> <66469.rc312772565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66469#discussion_r312773466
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

Unfortunately, using `pkgsCross.arm-embedded.buildPackages.gcc` results in a bunch of linker errors:

```
  LD      blackmagic
/nix/store/agqr6rs1qzmgfxdyb7vgxikpnf2c8fkm-arm-none-eabi-binutils-2.31.1/bin/arm-none-eabi-ld: error: blackmagic uses VFP register arguments, /nix/store/i6zr1rlhsi60yhawrl08iffiv9yjvj26-newlib-3.1.0-arm-none-eabi/arm-none-eabi/lib/libc.a(lib_a-abort.o) does not
/nix/store/agqr6rs1qzmgfxdyb7vgxikpnf2c8fkm-arm-none-eabi-binutils-2.31.1/bin/arm-none-eabi-ld: failed to merge target specific data of file /nix/store/i6zr1rlhsi60yhawrl08iffiv9yjvj26-newlib-3.1.0-arm-none-eabi/arm-none-eabi/lib/libc.a(lib_a-abort.o)
/nix/store/agqr6rs1qzmgfxdyb7vgxikpnf2c8fkm-arm-none-eabi-binutils-2.31.1/bin/arm-none-eabi-ld: error: blackmagic uses VFP register arguments, /nix/store/i6zr1rlhsi60yhawrl08iffiv9yjvj26-newlib-3.1.0-arm-none-eabi/arm-none-eabi/lib/libc.a(lib_a-atoi.o) does not
/nix/store/agqr6rs1qzmgfxdyb7vgxikpnf2c8fkm-arm-none-eabi-binutils-2.31.1/bin/arm-none-eabi-ld: failed to merge target specific data of file /nix/store/i6zr1rlhsi60yhawrl08iffiv9yjvj26-newlib-3.1.0-arm-none-eabi/arm-none-eabi/lib/libc.a(lib_a-atoi.o)
[...]
```

I'm not sure how to resolve this; I think it might be a limitation of nixpkgs' cross-compilation not targetting the right ARM cores?
