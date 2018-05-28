From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: update 2018_U1 -> 2018_U3
Date: Mon, 28 May 2018 21:47:44 +0000
Message-ID: <41134.c392607986@nixpkgs.nixlore.dev>
In-Reply-To: <41134@nixpkgs.nixlore.dev>
References: <41134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41134#issuecomment-392607986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41134&attempt_id=a6bfe9da-96ae-4b87-8a3f-a0e58ba41e0a)

Attempted: tbb

Partial log (click to expand)
```
clang++ -c -MMD -g -O2 -DUSE_PTHREAD -DDO_ITT_NOTIFY -stdlib=libc++ -m64 -mrtm  -Wall   -Wno-non-virtual-dtor -Wno-dangling-else -fPIC  -D__TBBMALLOC_BUILD=1 -I../../src -I../../src/rml/include -I../../include -I../../src/tbbmalloc -I../../src/tbbmalloc ../../src/tbbmalloc/tbb_function_replacement.cpp
clang -fPIC -o libtbbmalloc.dylib backend.o large_objects.o backref.o  tbbmalloc.o  itt_notify_malloc.o frontend.o  -ldl -lpthread -dynamiclib -install_name @rpath/libtbbmalloc.dylib -stdlib=libc++ -m64  -Wl,-exported_symbols_list,tbbmalloc.def
clang++ -fPIC -o libtbbmalloc_proxy.dylib proxy.o tbb_function_replacement.o  -ldl -lpthread libtbbmalloc.dylib -dynamiclib -install_name @rpath/libtbbmalloc_proxy.dylib -stdlib=libc++ -m64
make[1]: Leaving directory '/private/tmp/nix-build-tbb-2018_U3.drv-0/source/build/macos_intel64_clang_cc5.0.2_os10.13.2_release'
installing
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gnchwsj82rz7s31nbi5mabrgj05clgj4-tbb-2018_U3/lib
patching script interpreter paths in /nix/store/gnchwsj82rz7s31nbi5mabrgj05clgj4-tbb-2018_U3
/nix/store/gnchwsj82rz7s31nbi5mabrgj05clgj4-tbb-2018_U3
```
