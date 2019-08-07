From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.gnu64.stdenv does not build
Date: Wed, 07 Aug 2019 18:06:59 +0000
Message-ID: <66288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66288
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`pkgsCross.gnu64.stdenv` does not build. A depending derivation `ixrll78pps74v8zf3pgr8xcbzvwb2nda-x86_64-unknown-linux-gnu-stage-static-gcc-debug-7.4.0.drv` fails. As the name suggests, the static version of `gcc` cannot be built.

**To Reproduce**
Steps to reproduce the behavior:
1. Checkout latest `master` branch
2. `nix-build -A pkgsCross.gnu64.stdenv`
3. Build fails at `ixrll78pps74v8zf3pgr8xcbzvwb2nda-x86_64-unknown-linux-gnu-stage-static-gcc-debug-7.4.0.drv`

**Expected behavior**
`stdenv` is a critical component to build derivation for target `x86_64-unknown-linux-gnu`. The build should succeed.

**Screenshots**
```
builder for '/nix/store/ixrll78pps74v8zf3pgr8xcbzvwb2nda-x86_64-unknown-linux-gnu-stage-static-gcc-debug-7.4.0.drv' failed with exit code 2; last 10 log lines:
  g++  -I../../gcc-7.4.0/libcpp -I. -I../../gcc-7.4.0/libcpp/../include -I../../gcc-7.4.0/libcpp/include  -g -O2 -W -Wall -Wno-narrowing -Wwrite-strings -Wmissing-format-attribute -pedantic -Wno-long-long  -fno-exceptions -fno-rtti -I../../gcc-7.4.0/libcpp -I. -I../../gcc-7.4.0/libcpp/../include -I../../gcc-7.4.0/libcpp/include   -c -o symtab.o -MT symtab.o -MMD -MP -MF .deps/symtab.Tpo ../../gcc-7.4.0/libcpp/symtab.c
  g++  -I../../gcc-7.4.0/libcpp -I. -I../../gcc-7.4.0/libcpp/../include -I../../gcc-7.4.0/libcpp/include  -g -O2 -W -Wall -Wno-narrowing -Wwrite-strings -Wmissing-format-attribute -pedantic -Wno-long-long  -fno-exceptions -fno-rtti -I../../gcc-7.4.0/libcpp -I. -I../../gcc-7.4.0/libcpp/../include -I../../gcc-7.4.0/libcpp/include   -c -o traditional.o -MT traditional.o -MMD -MP -MF .deps/traditional.Tpo ../../gcc-7.4.0/libcpp/traditional.c
  g++  -I../../gcc-7.4.0/libcpp -I. -I../../gcc-7.4.0/libcpp/../include -I../../gcc-7.4.0/libcpp/include  -g -O2 -W -Wall -Wno-narrowing -Wwrite-strings -Wmissing-format-attribute -pedantic -Wno-long-long  -fno-exceptions -fno-rtti -I../../gcc-7.4.0/libcpp -I. -I../../gcc-7.4.0/libcpp/../include -I../../gcc-7.4.0/libcpp/include   -c -o init.o -MT init.o -MMD -MP -MF .deps/init.Tpo ../../gcc-7.4.0/libcpp/init.c
  rm -f libcpp.a
  ar cru libcpp.a charset.o directives.o directives-only.o errors.o expr.o files.o identifiers.o init.o lex.o line-map.o macro.o mkdeps.o pch.o symtab.o traditional.o
  ar: `u' modifier ignored since `D' is the default (see `U')
  ranlib libcpp.a
  make[2]: Leaving directory '/tmp/nix-build-x86_64-unknown-linux-gnu-stage-static-gcc-debug-7.4.0.drv-0/build/libcpp'
  make[1]: Leaving directory '/tmp/nix-build-x86_64-unknown-linux-gnu-stage-static-gcc-debug-7.4.0.drv-0/build'
  make: *** [Makefile:875: all] Error 2
```

**Additional context**

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.60, NixOS, 19.09pre186857.239fffc90d7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre187917.ac95de0d2ea, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66288
