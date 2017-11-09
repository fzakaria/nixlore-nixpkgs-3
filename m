From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cuneiform fails to build on Nixos Unstable Small
Date: Thu, 09 Nov 2017 06:29:55 +0000
Message-ID: <31406.c343060048@nixpkgs.nixlore.dev>
In-Reply-To: <31406@nixpkgs.nixlore.dev>
References: <31406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31406#issuecomment-343060048
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems the libcxx issue was solved but cuneiform still gives problems:

```
checking whether calloc is declared... [ 70%] Building C object cuneiform_src/Kern/rblock/CMakeFiles/rblock.dir/sources/winc/_adaptive.c.o
[  8%] Building CXX object interfaces/CMakeFiles/KDevPlatformInterfaces.dir/isourceformatter.cpp.o
[ 70%] Building C object cuneiform_src/Kern/rblock/CMakeFiles/rblock.dir/sources/new_c/_debug.c.o
yes
checking whether free is declared... In file included from /nix/store/xd2mlzvlgmskbyyb33lz2vdq15k74xpr-glibc-2.26-75-dev/include/string.h:431:0,
                 from /tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/rblock/../hhh/tigerh/h/c_types.h:82,
                 from /tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/rblock/../hhh/tigerh/h/iolib.h:65,
                 from /tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/rblock/sources/new_c/_debug.c:57:
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/rblock/../hhh/tigerh/h/strings.h:113:12: error: unknown type name 'uchar'
            uchar     language; // Pit 02-??-94
            ^~~~~
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/rblock/../hhh/tigerh/h/strings.h:122:12: error: unknown type name 'uint16_t'
            uint16_t     wFirst;
            ^~~~~~~~
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/rblock/../hhh/tigerh/h/strings.h:123:12: error: unknown type name 'uint16_t'
            uint16_t     wLast;
            ^~~~~~~~
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/rblock/../hhh/tigerh/h/strings.h:150:8: error: unknown type name 'Bool'
 extern Bool bNeedFreeString;
        ^~~~
make[2]: *** [cuneiform_src/Kern/rblock/CMakeFiles/rblock.dir/build.make:111: cuneiform_src/Kern/rblock/CMakeFiles/rblock.dir/sources/new_c/_debug.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2278: cuneiform_src/Kern/rblock/CMakeFiles/rblock.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/cq22hrpylyihbzvrbsy4kcr0la0arlzr-cuneiform-1.1.0.drv’ failed with exit code 2
building path(s) ‘/nix/store/0n1d63hzvkgb0kignprjph6vqw9jl4j0-fontconfig-etc’
cannot build derivation ‘/nix/store/pynwkf620nv611gkqvy665p4mqcizakc-pdfForts-git.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/s8rnnqndfyh10qn9clw31bx0kx8y08xh-php.ini’
building path(s) ‘/nix/store/p9hdfhq2hazbw7h7ljk33b6r5bm2l1mr-pluginsdk_3.1.1.1.zip’
building path(s) ‘/nix/store/qlgf6pkbxgmxzxpqzvmvf19ra85cw0vc-privoxy.conf’
building path(s) ‘/nix/store/nddql4m810ngwhjbw6h623laazdzfj0d-keymap’
cannot build derivation ‘/nix/store/p0f528sm5n8aa3s38z25xyq18ijpa157-system-path.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/7bjfk3ly9ldh8lxiylcxd3wjssvnhzzl-torrc’
building path(s) ‘/nix/store/krcm1hydqvdrvw0qn8wn3g62jyrzrfh4-torsocks.conf’
building path(s) ‘/nix/store/as0kmy0fqxslcrqkrvffl29yrxd6ngfb-udev-rules’
cannot build derivation ‘/nix/store/jl16c99casv7vvd5f25kcpvpryvh62gn-nixos-system-subi-18.03pre119946.b8abd97c3b.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jl16c99casv7vvd5f25kcpvpryvh62gn-nixos-system-subi-18.03pre119946.b8abd97c3b.drv’ failed
```
