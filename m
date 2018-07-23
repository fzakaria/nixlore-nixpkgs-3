From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Mon, 23 Jul 2018 19:14:29 +0000
Message-ID: <43980.c407169623@nixpkgs.nixlore.dev>
In-Reply-To: <43980@nixpkgs.nixlore.dev>
References: <43980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980#issuecomment-407169623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43980&attempt_id=8da160ea-60df-40ce-9204-4db6f4debb70)

Attempted: s6Dns, s6Networking, s6PortableUtils

The following builds were skipped because they don't evaluate on x86_64-darwin: s6LinuxUtils

Partial log (click to expand)
```
exec clang -D_POSIX_C_SOURCE=200809L -D_XOPEN_SOURCE=700 -iquote src/include-local -Isrc/include -Werror=implicit-function-declaration -Werror=implicit-int -Werror=pointer-sign -Werror=pointer-arith -I/nix/store/zqknkisv3w2zphkc6rvj76x1sx6zxldp-skalibs-2.6.0.1-dev/include  -pipe -Wall -std=c99 -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -Wa,--noexecstack -ffunction-sections -fdata-sections -O2 -fomit-frame-pointer -fno-stack-protector  -c -o src/execline/background.o src/execline/background.c
exec clang -o background -pipe -Wall -std=c99 -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -Wa,--noexecstack -ffunction-sections -fdata-sections -O2 -fomit-frame-pointer -fno-stack-protector    -L/nix/store/nk86wn5q1gbmmk32192jp611pxxh0c9p-skalibs-2.6.0.1-lib/lib src/execline/background.o libexecline.a.xyzzy /nix/store/nk86wn5q1gbmmk32192jp611pxxh0c9p-skalibs-2.6.0.1-lib/lib/libskarnet.a
clang-5.0: warning: argument unused during compilation: '-Wa,--noexecstack' [-Wunused-command-line-argument]
clang-5.0: error: unable to execute command: posix_spawn failed: Resource temporarily unavailable
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:136: background] Error 1
builder for '/nix/store/qr1whgy6f71qb8w91vg1lgaakysm8hbq-execline-2.3.0.3.drv' failed with exit code 2
cannot build derivation '/nix/store/hslczcd8awkyid2hvwksix5g0zvqzp8m-s6-2.6.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d04qd4rkbfp66bdmw70a1msai0r5f80d-s6-networking-2.3.0.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/d04qd4rkbfp66bdmw70a1msai0r5f80d-s6-networking-2.3.0.2.drv' failed
```
