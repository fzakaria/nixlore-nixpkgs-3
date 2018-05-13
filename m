From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: set -Wno-error=array-bounds
Date: Sun, 13 May 2018 11:18:06 +0000
Message-ID: <40432.c388619363@nixpkgs.nixlore.dev>
In-Reply-To: <40432@nixpkgs.nixlore.dev>
References: <40432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40432#issuecomment-388619363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40432&attempt_id=818ee887-801b-459e-85f7-984c6e6f7d48)

Attempted: nasm

Partial log (click to expand)
```
gcc -c -g -O3 -fwrapv -U__STRICT_ANSI__ -fno-common -Werror=attributes -W -Wall -pedantic -Wc90-c99-compat -Wno-long-long -Werror=implicit -Werror=missing-braces -Werror=return-type -Werror=trigraphs -Werror=pointer-arith -Werror=missing-prototypes -Werror=missing-declarations -Werror=comment -Werror=vla -DHAVE_CONFIG_H -I. -I. -I./include -I./include -I./x86 -I./x86 -I./asm -I./asm -I./disasm -I./disasm -I./output -I./output -o asm/nasm.o asm/nasm.c
In file included from ./include/nasm.h:46,
                 from asm/nasm.c:47:
./include/nasmlib.h:194:1: error: 'pure' attribute on function returning 'void' [-Werror=attributes]
 void pure_func seg_init(void);
 ^~~~
cc1: some warnings being treated as errors
make: *** [Makefile:75: asm/nasm.o] Error 1
builder for '/nix/store/d722jywi6vg56acmwgnvl6dqbdp663g7-nasm-2.13.03.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/d722jywi6vg56acmwgnvl6dqbdp663g7-nasm-2.13.03.drv' failed
```
