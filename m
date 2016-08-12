From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build of dclxvi fails on darwin
Date: Fri, 12 Aug 2016 17:02:34 +0000
Message-ID: <17701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17701
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
nix-env -i dclxvi -f ~/code/nixpkgs/
installing ‘dclxvi-2013-01-27’
these derivations will be built:
  /nix/store/3a4vbmxyj669zyxdj3ji34600n3fmvj5-dclxvi-2013-01-27.drv
building path(s) ‘/nix/store/fc1rii7nsaq8h0djj7m6jbfsydss5ix3-dclxvi-2013-01-27’
unpacking sources
unpacking source archive /nix/store/kw5mhzh4zjvfak0fs50004bzp89vr8s0-dclxvi-74009d58f2305be3b95d88717619bde8ecbdd9a2-src
source root is dclxvi-74009d58f2305be3b95d88717619bde8ecbdd9a2-src
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/1mkk0qjxh9r8q9z48v40zxrxgdp9jjbn-bash-4.3-p42/bin/bash   libdclxvipairing.so
gcc -shared -Wl,-soname=libdclxvipairing.so -o libdclxvipairing.so -O3 -fomit-frame-pointer -fPIC -DQHASM linefunction.c optate.c fpe.c fp2e.c fp6e.c fp12e.c curvepoint_fp.c twistpoint_fp2.c final_expo.c scalar.c parameters.c mul.c mydouble.c fp2e_add2.s fp2e_sub2.s fp2e_double2.s fp2e_triple2.s fp2e_neg2.s fp2e_mul.s fp2e_mul_fpe.s fp2e_short_coeffred.s fp2e_add.s fp2e_sub.s fp2e_parallel_coeffmul.s fp2e_mulxi.s fp2e_double.s fp2e_triple.s fp2e_neg.s fp2e_conjugate.s fpe_mul.s fp2e_square.s consts.s
/nix/store/1mkk0qjxh9r8q9z48v40zxrxgdp9jjbn-bash-4.3-p42/bin/bash: gcc: command not found
make: *** [Makefile:11: libdclxvipairing.so] Error 127
builder for ‘/nix/store/3a4vbmxyj669zyxdj3ji34600n3fmvj5-dclxvi-2013-01-27.drv’ failed with exit code 2
```

cc @wkennington @copumpkin
### Steps to reproduce

`nix-env -i dclxvi` from nixpkgs master
## Technical details
- System: OS X 10.9.5
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: master

(Not reproducible on NixOS 16.09.git.83a8948 (Flounder))

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17701
