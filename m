From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kexec-tools arch purity problem
Date: Sun, 24 Feb 2019 10:40:51 +0000
Message-ID: <56290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56290
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[clever@aarch64:~]$ nix-build '<nixpkgs>' -A kexectools --argstr system armv7l-linux
...
gcc -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -fno-zero-initialized-in-bss -mcmodel=large -fno-PIC -fno-stack-protector -fno-asynchronous-unwind-tables -Wundef -Werror-implicit-function-declaration -Wdeclaration-after-statement -Werror=implicit-int -Werror=strict-prototypes -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -mcmodel=large -fno-PIC -fno-stack-protector -fno-asynchronous-unwind-tables -Wundef -Werror-implicit-function-declaration -Wdeclaration-after-statement -Werror=implicit-int -Werror=strict-prototypes -I./purgatory/include -I./purgatory/arch/arm64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/vj20h5y4x1f7350z8rdd5a6fjzzyfs45-gcc-7.3.0/lib/gcc/armv7l-unknown-linux-gnueabihf/7.3.0/include  -c -MD -o purgatory/purgatory.o purgatory/purgatory.c
gcc: error: unrecognized command line option '-mcmodel=large'
gcc: error: unrecognized command line option '-mcmodel=large'
make: *** [Makefile:114: purgatory/purgatory.o] Error 1
builder for '/nix/store/j9zxkgp6x4c97r4j54ig53wp2ddz0mc1-kexec-tools-2.0.17.drv' failed with exit code 2
error: build of '/nix/store/j9zxkgp6x4c97r4j54ig53wp2ddz0mc1-kexec-tools-2.0.17.drv' failed
```
`kexec-tools` is auto-detecting an aarch64 host, and then passing invalid flags when doing an armv7 build

### Steps to reproduce

`nix-build '<nixpkgs>' -A kexectools --argstr system armv7l-linux` on an `aarch64-linux` box

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56290
