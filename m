From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 9.3.0 -> 9.4.0
Date: Wed, 10 Jan 2018 17:55:17 +0000
Message-ID: <33707.r87924489@nixpkgs.nixlore.dev>
In-Reply-To: <33707@nixpkgs.nixlore.dev>
References: <33707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33707#pullrequestreview-87924489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  clang '-D_DARWIN_USE_64_BIT_INODE=1' '-DUCONFIG_NO_SERVICE=1' '-DUCONFIG_NO_REGULAR_EXPRESSIONS=1' '-DU_ENABLE_DYLOAD=0' '-DU_STATIC_IMPLEMENTATION=1' '-DU_HAVE_STD_STRING=0' '-DUCONFIG_NO_BREAK_ITERATION=0' -I/nix/store/zhza28rq3gy93lacp1xvz3dmk3ybpvi6-zlib-1.2.11-dev/include -I/nix/store/1ws18qwp1qr8fmjkawq54blddll4ngma-libuv-1.18.0/include -I/nix/store/aql117ic0q8syma8yl9y1gqnv244aqa5-openssl-1.0.2n-dev/include -I../deps/icu-small/source/common -I../deps/icu-small/source/i18n -I../deps/icu-small/source/tools/toolutil  -Os -gdwarf-2 -mmacosx-version-min=10.7 -arch x86_64 -Wall -Wendif-labels -W -Wno-unused-parameter -fno-strict-aliasing -MMD -MF /private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/.deps//private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/obj.host/genccode/deps/icu-small/source/tools/genccode/genccode.o.d.raw   -c -o /private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/obj.host/genccode/deps/icu-small/source/tools/genccode/genccode.o ../deps/icu-small/source/tools/genccode/genccode.c
  clang++ '-D_DARWIN_USE_64_BIT_INODE=1' '-DUCONFIG_NO_SERVICE=1' '-DUCONFIG_NO_REGULAR_EXPRESSIONS=1' '-DU_ENABLE_DYLOAD=0' '-DU_STATIC_IMPLEMENTATION=1' '-DU_HAVE_STD_STRING=0' '-DUCONFIG_NO_BREAK_ITERATION=0' -I/nix/store/zhza28rq3gy93lacp1xvz3dmk3ybpvi6-zlib-1.2.11-dev/include -I/nix/store/1ws18qwp1qr8fmjkawq54blddll4ngma-libuv-1.18.0/include -I/nix/store/aql117ic0q8syma8yl9y1gqnv244aqa5-openssl-1.0.2n-dev/include -I../deps/icu-small/source/common -I../deps/icu-small/source/i18n -I../deps/icu-small/source/tools/toolutil  -Os -gdwarf-2 -mmacosx-version-min=10.7 -arch x86_64 -Wall -Wendif-labels -W -Wno-unused-parameter -std=gnu++0x -stdlib=libc++ -fno-rtti -fno-exceptions -fno-threadsafe-statics -fno-strict-aliasing -MMD -MF /private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/.deps//private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/obj.host/genccode/tools/icu/no-op.o.d.raw   -c -o /private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/obj.host/genccode/tools/icu/no-op.o ../tools/icu/no-op.cc
  clang++ -Wl,-no_pie -Wl,-search_paths_first -mmacosx-version-min=10.7 -arch x86_64 -L/private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release -stdlib=libc++  -o "/private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/genccode" /private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/obj.host/genccode/deps/icu-small/source/tools/genccode/genccode.o /private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/obj.host/genccode/tools/icu/no-op.o /private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/obj.host/tools/icu/libicutools.a -L/nix/store/dmj0jc03kkhq1238y88gm5rvppgvi2ff-zlib-1.2.11/lib -lz -L/nix/store/1ws18qwp1qr8fmjkawq54blddll4ngma-libuv-1.18.0/lib -luv -L/nix/store/f85paimpq2kybp51ldxkpljrkgrr1s7w-openssl-1.0.2n/lib -lcrypto -lssl
ld: file not found: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [tools/icu/genccode.host.mk:183: /private/tmp/nix-build-nodejs-9.4.0.drv-0/node-v9.4.0/out/Release/genccode] Error 1
rm 1417c228ec7f22c7a2e76b1d2ab318643c67b2c6.intermediate
make: *** [Makefile:89: node] Error 2
builder for '/nix/store/v1ihbx4wffxx0s946xc50lmxmhxdcrb9-nodejs-9.4.0.drv' failed with exit code 2
error: build of '/nix/store/v1ihbx4wffxx0s946xc50lmxmhxdcrb9-nodejs-9.4.0.drv' failed
```
