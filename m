From: "bwolf" <bwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Darwin support for ccls
Date: Tue, 12 Mar 2019 22:18:38 +0000
Message-ID: <56673.c472203182@nixpkgs.nixlore.dev>
In-Reply-To: <56673@nixpkgs.nixlore.dev>
References: <56673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56673#issuecomment-472203182
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how to use this. I cannot build it in my clone of Nixpkgs. I'm on 10.14.3 with Nix 2.2.1.
```
[ 86%] Building CXX object tools/extra/clangd/xpc/CMakeFiles/clangdXpcJsonConversions.dir/Conversion.cpp.o
In file included from /private/var/folders/pw/0qj665hx4w19p13bh8y630xm0000gp/T/nix-build-clang-8.0.0rc2.drv-0/clang/tools/extra/clangd/xpc/Conversion.cpp:10:
/private/var/folders/pw/0qj665hx4w19p13bh8y630xm0000gp/T/nix-build-clang-8.0.0rc2.drv-0/clang/tools/extra/clangd/xpc/../xpc/Conversion.h:14:10: fatal error: 'xpc/xpc.h' file not found
#include <xpc/xpc.h>
         ^~~~~~~~~~~
1 error generated.
make[2]: *** [tools/extra/clangd/xpc/CMakeFiles/clangdXpcJsonConversions.dir/build.make:63: tools/extra/clangd/xpc/CMakeFiles/clangdXpcJsonConversions.dir/Conversion.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:8424: tools/extra/clangd/xpc/CMakeFiles/clangdXpcJsonConversions.dir/all] Error 2
```
And later:
```
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/n8gjmwfpl3cbiyb0v6ki09nnj2qzg67p-clang-8.0.0rc2.drv' failed with exit code 2
cannot build derivation '/nix/store/7hknhfb23ndwb444vc6mzcf2wvr20crh-ccls-0.20190301.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7hknhfb23ndwb444vc6mzcf2wvr20crh-ccls-0.20190301.drv' failed
```
I issued the following commands to build:
```
export NIXPKGS=~/Code/Play/nixpkgs
nix-build $NIXPKGS -A ccls
```
