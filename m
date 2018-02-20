From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: get rid of composableDerivation
Date: Tue, 20 Feb 2018 22:28:23 +0000
Message-ID: <35243.c367142966@nixpkgs.nixlore.dev>
In-Reply-To: <35243@nixpkgs.nixlore.dev>
References: <35243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35243#issuecomment-367142966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35243&attempt_id=2f5d0f0c-debb-4280-94c1-a8bf391dcfc7)

Partial log (click to expand)
```
/build/hdf-4.2.12/hdf/src/vgp.c:3482:13: error: unknown type name 'uint16'
             uint16 *refarray /* IN/OUT: ref array to fill */)
             ^~~~~~
make[2]: *** [hdf/src/CMakeFiles/hdf-shared.dir/build.make:1263: hdf/src/CMakeFiles/hdf-shared.dir/vgp.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:984: hdf/src/CMakeFiles/hdf-shared.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/aamszlnixdnhnls4ac28jkmvzq2q69mf-hdf-4.2.12.drv' failed with exit code 2
cannot build derivation '/nix/store/rx51xx9c7wa5p9yimkxmg2lhgxgpa9x1-gdal-2.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/900zi85pgixsrk7mxcb8kaa4lzd4c8p4-postgis-2.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/900zi85pgixsrk7mxcb8kaa4lzd4c8p4-postgis-2.4.0.drv' failed
```
