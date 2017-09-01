From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-stdenv: fix default stdlib
Date: Fri, 01 Sep 2017 21:48:01 +0000
Message-ID: <28870.c326690892@nixpkgs.nixlore.dev>
In-Reply-To: <28870@nixpkgs.nixlore.dev>
References: <28870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28870#issuecomment-326690892
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine, `NIX_CXXSTDLIB_COMPILE` will be either empty or the default at that point.

```
$ nix-shell -E 'with import ./. {}; llvmPackages.stdenv.mkDerivation { name = "foo"; }' --run 'NIX_DEBUG=1 $CXX'
HARDENING: disabled flags: IGNORED_KEY
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling fortify
HARDENING: enabling stackprotector
HARDENING: enabling pic
HARDENING: enabling strictoverflow
HARDENING: enabling format
HARDENING: enabling relro
HARDENING: enabling bindnow
extra flags before to /nix/store/gmb9n24q2brhd3x2z1c5zv3psy1yv4jk-clang-4.0.1/bin/clang++:
  ''
original flags to /nix/store/gmb9n24q2brhd3x2z1c5zv3psy1yv4jk-clang-4.0.1/bin/clang++:
  ''
extra flags after to /nix/store/gmb9n24q2brhd3x2z1c5zv3psy1yv4jk-clang-4.0.1/bin/clang++:
  -B/nix/store/gmb9n24q2brhd3x2z1c5zv3psy1yv4jk-clang-4.0.1/lib
  -B/nix/store/yz5vwqycca5jrgcdigxyj5776jalbvsh-glibc-2.25/lib/
  -idirafter
  /nix/store/6jyqh11wgbam661h9sqfpydan6jhsh30-glibc-2.25-dev/include
  -idirafter
  -B/nix/store/i3knpsfj710dxmpx73vbh16mhfpv4jnh-clang-wrapper-4.0.1/bin/
  -isystem
  /nix/store/dj2w6h9vyma0bvrchb8npwk6s1m62j10-gcc-6.4.0/include/c++/6.4.0
  -isystem
  /nix/store/dj2w6h9vyma0bvrchb8npwk6s1m62j10-gcc-6.4.0/include/c++/6.4.0/x86_64-unknown-linux-gnu
  -O2
  -D_FORTIFY_SOURCE=2
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -fPIC
  -fno-strict-overflow
  -Wformat
  -Wformat-security
  -Werror=format-security
clang-4.0: error: no input files
```
