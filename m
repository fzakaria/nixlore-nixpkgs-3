From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 4.1.2 -> 4.2.1
Date: Wed, 14 Oct 2015 19:13:49 +0000
Message-ID: <10359.c148163605@nixpkgs.nixlore.dev>
In-Reply-To: <10359@nixpkgs.nixlore.dev>
References: <10359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10359#issuecomment-148163605
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails on Darwin (with XCode installed):

```
...
../src/node_crypto_clienthello.cc
  clang++ '-D_DARWIN_USE_64_BIT_INODE=1' '-DNODE_ARCH="x64"' '-DNODE_WANT_INTERNALS=1' '-DV8_DEPRECATION_WARNINGS=1' '-DHAVE_OPENSSL=1' '-D__POSIX__' '-DNODE_PLATFORM="darwin"' '-DHTTP_PARSER_STRICT=0' -I/nix/store/i887d7ds98jfis41rfxb3c29cr27d55z-zlib-1.2.8/include -I/nix/store/4inq4v6xyi1ldb5xmbll6q6wdr5w3c8v-libuv-1.7.5/include -I/nix/store/jwcqdv5xfdadfg0xpjf8qjihd3hqcys0-openssl-1.0.2d/include -I../src -I../tools/msvs/genfiles -I../deps/uv/src/ares -I/private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/obj/gen -I../deps/v8 -I../deps/cares/include -I../deps/v8/include -I../deps/http_parser  -Os -gdwarf-2 -mmacosx-version-min=10.5 -arch x86_64 -Wall -Wendif-labels -W -Wno-unused-parameter -std=gnu++0x -fno-rtti -fno-exceptions -fno-threadsafe-statics -fno-strict-aliasing -MMD -MF /private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/.deps//private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/obj.target/node/src/tls_wrap.o.d.raw  -c -o /private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/obj.target/node/src/tls_wrap.o ../src/tls_wrap.cc
  clang++ -Wl,-search_paths_first -mmacosx-version-min=10.5 -arch x86_64 -L/private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release  -o "/private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/cctest" /private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/obj.target/cctest/test/cctest/util.o /private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/libgtest.a /private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/libv8_libplatform.a /private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/libv8_base.a /private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/libv8_libbase.a /private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/libv8_nosnapshot.a -L/nix/store/i887d7ds98jfis41rfxb3c29cr27d55z-zlib-1.2.8/lib -lz -L/nix/store/4inq4v6xyi1ldb5xmbll6q6wdr5w3c8v-libuv-1.7.5/lib -luv -lpthread -ldl -L/nix/store/jwcqdv5xfdadfg0xpjf8qjihd3hqcys0-openssl-1.0.2d/lib -lssl -lcrypto
ld: library not found for -lgcc_s.10.5
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
cctest.target.mk:166: recipe for target '/private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/cctest' failed
make[1]: *** [/private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out/Release/cctest] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-nodejs-4.2.1.drv-0/node-v4.2.1/out'
Makefile:45: recipe for target 'node' failed
make: *** [node] Error 2
builder for ‘/nix/store/ygh9x9mlgijmcxwd54dkw0y97mbf27m5-nodejs-4.2.1.drv’ failed with exit code 2
error: build of ‘/nix/store/ygh9x9mlgijmcxwd54dkw0y97mbf27m5-nodejs-4.2.1.drv’ failed
/nix/var/nix/profiles/default/bin/nix-shell: failed to build all dependencies
```

```
$ uname -a
Darwin Utkus-MacBook-Pro.local 14.5.0 Darwin Kernel Version 14.5.0: Wed Jul 29 02:26:53 PDT 2015; root:xnu-2782.40.9~1/RELEASE_X86_64 x86_64 i386 MacBookPro11,1 Darwin
```
