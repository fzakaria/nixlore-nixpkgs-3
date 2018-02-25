From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: ship with development headers
Date: Sun, 25 Feb 2018 22:30:26 +0000
Message-ID: <35568.c368351292@nixpkgs.nixlore.dev>
In-Reply-To: <35568@nixpkgs.nixlore.dev>
References: <35568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35568#issuecomment-368351292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35568&attempt_id=8e6b7a8c-3cb9-42a7-a895-0f96e5270c93)

Partial log (click to expand)
```
                          ^
../deps/v8/src/crankshaft/lithium.h:322:45: note: add an explicit instantiation declaration to suppress this warning if 'v8::internal::LSubKindOperand<v8::internal::LOperand::Kind::STACK_SLOT, 128>::cache' is explicitly instantiated in another translation unit
    if (index < kNumCachedOperands) return &cache[index];
                                            ^
2 warnings generated.
  clang++ '-D_DARWIN_USE_64_BIT_INODE=1' '-DV8_TARGET_ARCH_X64' '-DENABLE_DISASSEMBLER' '-DV8_I18N_SUPPORT' '-DV8_IMMINENT_DEPRECATION_WARNINGS' '-DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_STATIC' '-DUCONFIG_NO_TRANSLITERATION=1' '-DUCONFIG_NO_SERVICE=1' '-DUCONFIG_NO_REGULAR_EXPRESSIONS=1' '-DU_ENABLE_DYLOAD=0' '-DU_STATIC_IMPLEMENTATION=1' '-DU_HAVE_STD_STRING=0' '-DUCONFIG_NO_BREAK_ITERATION=0' '-DUCONFIG_NO_LEGACY_CONVERSION=1' '-DUCONFIG_NO_CONVERSION=1' -I../deps/v8 -I../deps -I/nix/store/cnc0bkx679bir5911vjkhbmgzz01dw50-zlib-1.2.11-dev/include -I/nix/store/wcyj6bymy0y1bql8rh9x12xggcb1b5i7-libuv-1.19.1/include -I/nix/store/10r3ph2pz4z3yxxjnvnqkkvn5pz01ipm-openssl-1.0.2n-dev/include -I../deps/icu-small/source/i18n -I../deps/icu-small/source/common  -O3 -gdwarf-2 -fstrict-aliasing -mmacosx-version-min=10.7 -arch x86_64 -Wall -Wendif-labels -W -Wno-unused-parameter -std=gnu++0x -fno-rtti -fno-exceptions -fno-threadsafe-statics -fno-strict-aliasing -MMD -MF /private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/.deps//private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/obj.target/v8_base/deps/v8/src/full-codegen/x64/full-codegen-x64.o.d.raw   -c -o /private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/obj.target/v8_base/deps/v8/src/full-codegen/x64/full-codegen-x64.o ../deps/v8/src/full-codegen/x64/full-codegen-x64.cc
  clang++ '-D_DARWIN_USE_64_BIT_INODE=1' '-DV8_TARGET_ARCH_X64' '-DENABLE_DISASSEMBLER' '-DV8_I18N_SUPPORT' '-DV8_IMMINENT_DEPRECATION_WARNINGS' '-DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_STATIC' '-DUCONFIG_NO_TRANSLITERATION=1' '-DUCONFIG_NO_SERVICE=1' '-DUCONFIG_NO_REGULAR_EXPRESSIONS=1' '-DU_ENABLE_DYLOAD=0' '-DU_STATIC_IMPLEMENTATION=1' '-DU_HAVE_STD_STRING=0' '-DUCONFIG_NO_BREAK_ITERATION=0' '-DUCONFIG_NO_LEGACY_CONVERSION=1' '-DUCONFIG_NO_CONVERSION=1' -I../deps/v8 -I../deps -I/nix/store/cnc0bkx679bir5911vjkhbmgzz01dw50-zlib-1.2.11-dev/include -I/nix/store/wcyj6bymy0y1bql8rh9x12xggcb1b5i7-libuv-1.19.1/include -I/nix/store/10r3ph2pz4z3yxxjnvnqkkvn5pz01ipm-openssl-1.0.2n-dev/include -I../deps/icu-small/source/i18n -I../deps/icu-small/source/common  -O3 -gdwarf-2 -fstrict-aliasing -mmacosx-version-min=10.7 -arch x86_64 -Wall -Wendif-labels -W -Wno-unused-parameter -std=gnu++0x -fno-rtti -fno-exceptions -fno-threadsafe-statics -fno-strict-aliasing -MMD -MF /private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/.deps//private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/obj.target/v8_base/deps/v8/src/ic/x64/access-compiler-x64.o.d.raw   -c -o /private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/obj.target/v8_base/deps/v8/src/ic/x64/access-compiler-x64.o ../deps/v8/src/ic/x64/access-compiler-x64.cc
  clang++ '-D_DARWIN_USE_64_BIT_INODE=1' '-DV8_TARGET_ARCH_X64' '-DENABLE_DISASSEMBLER' '-DV8_I18N_SUPPORT' '-DV8_IMMINENT_DEPRECATION_WARNINGS' '-DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_STATIC' '-DUCONFIG_NO_TRANSLITERATION=1' '-DUCONFIG_NO_SERVICE=1' '-DUCONFIG_NO_REGULAR_EXPRESSIONS=1' '-DU_ENABLE_DYLOAD=0' '-DU_STATIC_IMPLEMENTATION=1' '-DU_HAVE_STD_STRING=0' '-DUCONFIG_NO_BREAK_ITERATION=0' '-DUCONFIG_NO_LEGACY_CONVERSION=1' '-DUCONFIG_NO_CONVERSION=1' -I../deps/v8 -I../deps -I/nix/store/cnc0bkx679bir5911vjkhbmgzz01dw50-zlib-1.2.11-dev/include -I/nix/store/wcyj6bymy0y1bql8rh9x12xggcb1b5i7-libuv-1.19.1/include -I/nix/store/10r3ph2pz4z3yxxjnvnqkkvn5pz01ipm-openssl-1.0.2n-dev/include -I../deps/icu-small/source/i18n -I../deps/icu-small/source/common  -O3 -gdwarf-2 -fstrict-aliasing -mmacosx-version-min=10.7 -arch x86_64 -Wall -Wendif-labels -W -Wno-unused-parameter -std=gnu++0x -fno-rtti -fno-exceptions -fno-threadsafe-statics -fno-strict-aliasing -MMD -MF /private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/.deps//private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/obj.target/v8_base/deps/v8/src/ic/x64/handler-compiler-x64.o.d.raw   -c -o /private/tmp/nix-build-nodejs-6.13.0.drv-0/node-v6.13.0/out/Release/obj.target/v8_base/deps/v8/src/ic/x64/handler-compiler-x64.o ../deps/v8/src/ic/x64/handler-compiler-x64.cc
building of '/nix/store/jglcc6smx1a40n6zgw8ymrd2iywz4kly-nodejs-6.13.0.drv' timed out after 1800 seconds
error: build of '/nix/store/jglcc6smx1a40n6zgw8ymrd2iywz4kly-nodejs-6.13.0.drv' failed
```
