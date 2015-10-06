From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OS X 10.11 (El Capitan) linker error for CoreFoundation
Date: Tue, 06 Oct 2015 19:29:08 +0000
Message-ID: <10263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this message trying to install many packages.

``` sh
ld: framework not found CoreFoundation
```

``` sh
xcrun --sdk macosx"$(/usr/bin/sw_vers -productVersion | /usr/bin/cut -d. -f1,2)" --show-sdk-path 
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.11.sdk
```

I do have:

``` sh
    llvmPackages = recurseIntoAttrs llvmPackages_37;
```

in ~/.nixpkgs/config.nix

Partial log:

``` sh
gcc -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes  Parser/acceler.o Parser/grammar1.o Parser/listnode.o Parser/node.o Parser/parser.o Parser/parsetok.o Parser/bitset.o Parser/metagrammar.o Parser/firstsets.o Parser/grammar.o Parser/pgen.o Objects/obmalloc.o Python/mysnprintf.o Python/pyctype.o Parser/tokenizer_pgen.o Parser/printgrammar.o Parser/pgenmain.o -ldl  -framework CoreFoundation -o Parser/pgen
ld: framework not found CoreFoundation
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Parser/pgen] Error 1
make: *** [Include/graminit.h] Error 2
make: *** Waiting for unfinished jobs....
1 warning generated.
builder for ‘/nix/store/hf2jmbchc53m9zvfnymnv6z1s3c5n10l-python-2.7.10.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/6sz1a6lw41w5q0xxd01j9bzzk91x2925-llvm-3.7.0.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/z7jmwsfqn15za3q080573vry2agicy9m-sharutils-4.11.1.tar.bz2’
cannot build derivation ‘/nix/store/52gglykj7z3bxhbjxywzswn3c3vazkzf-clang-3.7.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/160r1xha057ms4rhp14k1z5i449124g6-clang-wrapper-3.7.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/djm8n0h6nd0k3c9fyhs1ivyxr2vimzia-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
killing process 55112
cannot build derivation ‘/nix/store/r8mx1wrbb599dyxldb2b98k4v6xrrm0z-julia-0.3.11.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/r8mx1wrbb599dyxldb2b98k4v6xrrm0z-julia-0.3.11.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10263
