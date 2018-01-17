From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.extfat-nofuse: fix libelf dependency
Date: Wed, 17 Jan 2018 02:41:48 +0000
Message-ID: <33963.r89314816@nixpkgs.nixlore.dev>
In-Reply-To: <33963@nixpkgs.nixlore.dev>
References: <33963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33963#pullrequestreview-89314816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
  LD [M]  /build/exfat-nofuse-de4c760bc9a05ead83bc3ec6eec6cf1fb106f523-src/exfat.ko
/nix/store/87z9n9w70q8xmp2dsxanx7gr7q77j0zs-binutils-2.28.1/bin/ld: cannot open linker script file /nix/store/rggld23558fyzpzph120173496k18k0f-linux-4.14.13-dev/lib/modules/4.14.13/source/arch/arm64/kernel/module.lds: No such file or directory
make[4]: *** [/nix/store/rggld23558fyzpzph120173496k18k0f-linux-4.14.13-dev/lib/modules/4.14.13/source/scripts/Makefile.modpost:129: /build/exfat-nofuse-de4c760bc9a05ead83bc3ec6eec6cf1fb106f523-src/exfat.ko] Error 1
make[3]: *** [/nix/store/rggld23558fyzpzph120173496k18k0f-linux-4.14.13-dev/lib/modules/4.14.13/source/Makefile:1511: modules] Error 2
make[2]: *** [Makefile:146: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/rggld23558fyzpzph120173496k18k0f-linux-4.14.13-dev/lib/modules/4.14.13/build'
make: *** [Makefile:35: all] Error 2
builder for '/nix/store/fhgc8ivmlmcjq5zz28bbpj6hmhj6nahs-exfat-nofuse-2017-06-19-4.14.13.drv' failed with exit code 2
error: build of '/nix/store/fhgc8ivmlmcjq5zz28bbpj6hmhj6nahs-exfat-nofuse-2017-06-19-4.14.13.drv', '/nix/store/xlying3nn5q65s4yx4ijp48ar99xrhgv-exfat-nofuse-2017-06-19-4.4.111.drv' failed
```
