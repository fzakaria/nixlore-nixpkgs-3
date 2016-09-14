From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl: add support for llvm backend
Date: Wed, 14 Sep 2016 13:26:33 +0000
Message-ID: <18566.c247011835@nixpkgs.nixlore.dev>
In-Reply-To: <18566@nixpkgs.nixlore.dev>
References: <18566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18566#issuecomment-247011835
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to build `ghdl_mcode` on Linux (x86_64):

```
./ortho_code-x86-abi.o: In function `ortho_code__x86__abi__link_intrinsics':
/tmp/rasen/nix-build-ghdl-mcode-0.33.drv-0/ghdl-v0.33-src/src/ortho/mcode/ortho_code-x86-abi.adb:775: undefined reference to `__muldi3'
/tmp/rasen/nix-build-ghdl-mcode-0.33.drv-0/ghdl-v0.33-src/src/ortho/mcode/ortho_code-x86-abi.adb:779: undefined reference to `__divdi3'
/tmp/rasen/nix-build-ghdl-mcode-0.33.drv-0/ghdl-v0.33-src/src/ortho/mcode/ortho_code-x86-abi.adb:783: undefined reference to `__moddi3'
collect2: ld returned 1 exit status
gnatlink: error when calling /nix/store/6qqkwjbga7gcsywl028zw2pvhy43czr2-gnat-wrapper-4.5.4/bin/gcc
gnatmake: *** link failed.
make: *** [Makefile:95: ghdl_mcode] Error 4
builder for ‘/nix/store/vd5k2fzszak1mb89bqy5ysw0kdwhwglw-ghdl-mcode-0.33.drv’ failed with exit code 2
error: build of ‘/nix/store/vd5k2fzszak1mb89bqy5ysw0kdwhwglw-ghdl-mcode-0.33.drv’ failed
```

Can we use i686 stdenv to build this?

`ghdl_llvm` builds fine.
