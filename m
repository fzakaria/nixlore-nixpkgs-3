From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sun, 14 Oct 2018 00:55:02 +0000
Message-ID: <48301.c429587397@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429587397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=70da088e-4f52-4a9d-8b9e-639fb8fe4273)

Attempted: monero, monero-gui, xmr-stak

Partial log (click to expand)
```
/build/source/xmrstak/backend/cpu/crypto/asm/cryptonight_v8_double_main_loop_sandybridge_linux.inc:406: Error: unknown mnemonic `movq' -- `movq xmm0,r8'
/build/source/xmrstak/backend/cpu/crypto/asm/cryptonight_v8_double_main_loop_sandybridge_linux.inc:407: Error: unknown mnemonic `punpcklqdq' -- `punpcklqdq xmm5,xmm0'
/build/source/xmrstak/backend/cpu/crypto/asm/cryptonight_v8_double_main_loop_sandybridge_linux.inc:408: Error: unknown mnemonic `jmp' -- `jmp sqrt_fix_2_ret_sandybridge'
/build/source/xmrstak/backend/cpu/crypto/asm/cryptonight_v8_main_loop.S:36: Error: operand 1 must be an integer or stack pointer register -- `add rsp,48'
/build/source/xmrstak/backend/cpu/crypto/asm/cryptonight_v8_main_loop.S:37: Error: operand 1 must be an integer register -- `ret 0'
make[2]: *** [CMakeFiles/xmr-stak-asm.dir/build.make:63: CMakeFiles/xmr-stak-asm.dir/xmrstak/backend/cpu/crypto/asm/cryptonight_v8_main_loop.S.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:110: CMakeFiles/xmr-stak-asm.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/qsx9m9778nzxm3qw10r6ndvcl2isxv4k-xmr-stak-2.5.0.drv' failed with exit code 2
error: build of '/nix/store/qsx9m9778nzxm3qw10r6ndvcl2isxv4k-xmr-stak-2.5.0.drv' failed
```
