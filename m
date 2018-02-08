From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_3_16_14: fix on darwin
Date: Thu, 08 Feb 2018 20:20:39 +0000
Message-ID: <34685.c364236258@nixpkgs.nixlore.dev>
In-Reply-To: <34685@nixpkgs.nixlore.dev>
References: <34685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34685#issuecomment-364236258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34685&attempt_id=d4ed2dcf-1863-47ea-8e28-93dc470d959f)

Partial log (click to expand)
```
../src/x64/assembler-x64.h:468:40: error: 'V8_UINT64_C' was not declared in this scope
     return (supported_ & (V8_UINT64_C(1) << f)) != 0;
                                        ^
make: *** [tools/gyp/v8_base.target.mk:225: /build/v8-3.16.14.11/out/Release/obj.target/v8_base/src/hydrogen.o] Error 1
make: *** [tools/gyp/v8_base.target.mk:225: /build/v8-3.16.14.11/out/Release/obj.target/v8_base/src/codegen.o] Error 1
make: *** [tools/gyp/v8_base.target.mk:225: /build/v8-3.16.14.11/out/Release/obj.target/v8_base/src/jsregexp.o] Error 1
make: *** [tools/gyp/v8_base.target.mk:225: /build/v8-3.16.14.11/out/Release/obj.target/v8_base/src/lithium-allocator.o] Error 1
make: Leaving directory '/build/v8-3.16.14.11/out'
builder for '/nix/store/aqfpq4vrw87l23clgvwdni61p1m8l9as-v8-3.16.14.11.drv' failed with exit code 2
error: build of '/nix/store/aqfpq4vrw87l23clgvwdni61p1m8l9as-v8-3.16.14.11.drv' failed
```
