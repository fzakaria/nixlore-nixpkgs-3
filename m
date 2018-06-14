From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2018_U3 -> 2018_U4
Date: Thu, 14 Jun 2018 04:11:23 +0000
Message-ID: <41958.c397164760@nixpkgs.nixlore.dev>
In-Reply-To: <41958@nixpkgs.nixlore.dev>
References: <41958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41958#issuecomment-397164760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41958&attempt_id=23e3525a-892a-4022-a2d8-ef1e29f5a8b3)

Attempted: tbb

Partial log (click to expand)
```
clang++ -c -MMD -g -O2 -DUSE_PTHREAD -DDO_ITT_NOTIFY -stdlib=libc++ -m64 -mrtm    -fno-rtti -fno-exceptions -D__TBBMALLOC_BUILD=1  -Wno-non-virtual-dtor -Wno-dangling-else -fPIC  -I../../src -I../../src/rml/include -I../../include -I../../src/tbbmalloc -I../../src/tbbmalloc ../../src/tbbmalloc/large_objects.cpp
clang -fPIC -o libtbbmalloc.dylib backend.o large_objects.o backref.o  tbbmalloc.o  itt_notify_malloc.o frontend.o  -ldl -lpthread -dynamiclib -install_name @rpath/libtbbmalloc.dylib -stdlib=libc++ -m64  -Wl,-exported_symbols_list,tbbmalloc.def
clang++ -fPIC -o libtbbmalloc_proxy.dylib proxy.o tbb_function_replacement.o  -ldl -lpthread libtbbmalloc.dylib -dynamiclib -install_name @rpath/libtbbmalloc_proxy.dylib -stdlib=libc++ -m64
make[1]: Leaving directory '/private/tmp/nix-build-tbb-2018_U4.drv-0/source/build/macos_intel64_clang_cc5.0.2_os10.12.2_release'
installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/07yybbbndl7v73cda63a19k1c41zsds6-tbb-2018_U4/lib
patching script interpreter paths in /nix/store/07yybbbndl7v73cda63a19k1c41zsds6-tbb-2018_U4
/nix/store/07yybbbndl7v73cda63a19k1c41zsds6-tbb-2018_U4
```
