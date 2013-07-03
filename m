From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk doesn't compile on stdenv-updates
Date: Wed, 03 Jul 2013 04:08:44 +0000
Message-ID: <707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/707
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at current stdenv-updates (73183e5c709d8c2e16ccc9161fe93f6139bedc85).

Last few lines of the build output:

```
gcc -g -o launcher/java.o -c /tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/share/tools/launcher/java.c -MMD -m64 -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/os/posix/launcher -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/share/vm/prims -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/share/tools/launcher -DFULL_VERSION=\"23.2-b09\" -DJDK_MAJOR_VERSION=\"1\" -DJDK_MINOR_VERSION=\"7\" -DARCH=\"amd64\" -DGAMMA -DLAUNCHER_TYPE=\"gamma\" -DLINK_INTO_LIBJVM -DTARGET_OS_FAMILY_linux -DTARGET_ARCH_x86 -DTARGET_ARCH_MODEL_x86_64 -DTARGET_OS_ARCH_linux_x86 -DTARGET_OS_ARCH_MODEL_linux_x86_64 -DTARGET_COMPILER_gcc -DLINUX -D_GNU_SOURCE -DAMD64 -DPRODUCT -I. -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/share/vm/prims -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/share/vm -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/share/vm/precompiled -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/cpu/x86/vm -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/os_cpu/linux_x86/vm -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/os/linux/vm -I/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/os/posix/vm -I../generated -DHOTSPOT_RELEASE_VERSION="\"23.2-b09\"" -DHOTSPOT_BUILD_TARGET="\"product\"" -DHOTSPOT_BUILD_USER="\"nixbld10\"" -DHOTSPOT_LIB_ARCH=\"amd64\" -DHOTSPOT_VM_DISTRO="\"OpenJDK\""
building hotspot
sed -e 's/@@LIBARCH@@/amd64/g' /tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/src/os/posix/launcher/launcher.script > hotspot
chmod +x hotspot
building gamma
echo Linking launcher...
Linking launcher...
gcc -m64 -Xlinker -O1   -Xlinker -z -Xlinker noexecstack -m64 -Xlinker -export-dynamic  -L `pwd` -o gamma launcher/java_md.o launcher/wildcard.o launcher/jli_util.o launcher/java.o -ljvm -lm -ldl -lpthread
/nix/store/313ghzycn3sn80kv146sbv0wmm2jhmc8-binutils-2.23.2/bin/ld: cannot find -ljvm
collect2: error: ld returned 1 exit status
make[6]: *** [gamma] Error 1
make[6]: Leaving directory `/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/build/linux-amd64/hotspot/outputdir/linux_amd64_compiler2/product'
make[5]: *** [the_vm] Error 2
make[5]: Leaving directory `/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/build/linux-amd64/hotspot/outputdir/linux_amd64_compiler2/product'
make[4]: *** [product] Error 2
make[4]: Leaving directory `/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/build/linux-amd64/hotspot/outputdir'
make[3]: *** [generic_build2] Error 2
make[3]: Leaving directory `/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/make'
make[2]: *** [product] Error 2
make[2]: Leaving directory `/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk/hotspot/make'
make[1]: *** [hotspot-build] Error 2
make[1]: Leaving directory `/tmp/nix-build-openjdk-7u6b24.drv-0/openjdk'
make: *** [build_product_image] Error 2
builder for `/nix/store/gzmbshb9h04v0vp0pb0319spzpp8r3wl-openjdk-7u6b24.drv' failed with exit code 2
cannot build derivation `/nix/store/yd8v0hjskhgdj4mjjrcjcf60agi6gjs1-openjdk-7u6b24.drv': 1 dependencies couldn't be built
error: build of `/nix/store/yd8v0hjskhgdj4mjjrcjcf60agi6gjs1-openjdk-7u6b24.drv' failed
james angel-nixos ~/tmp $ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/707
