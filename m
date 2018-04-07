From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to override the default compiler
Date: Sat, 07 Apr 2018 15:23:17 +0000
Message-ID: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking to compile some packages using gcc 4.8. My original thought was to only override ```stdenv``` for C++ packages (I assumed that only C++ ABI will be incompatible between gcc7 and gcc4.8). This worked well until I've tried to build boost:
```nix
{ nixpkgs ? import <nixpkgs> {} }:

let
  stdenv = nixpkgs.overrideCC nixpkgs.stdenv nixpkgs.gcc48;
in
  {
    boost = nixpkgs.boost.override { inherit stdenv; };
  }
```
This clearly builds ```gcc-gnu-7.3.0``` configuration that is incompatible with the rest of my packages. This seems to be due to boost using ```buildPackages.stdenv.cc``` in ```nativeBuildInputs```, which I don't quite understand.

I've decided that I might need to do a global override (actually I would prefer it that way). My first thought was to use overlays:
```nix
{ nixpkgs ? import <nixpkgs> {} }:

let
  overlay = self: super: {
    stdenv = super.overrideCC nixpkgs.stdenv nixpkgs.gcc48;
  };
in
  import <nixpkgs> { overlays = [ overlay ]; }
```
This is ugly, but it fixes boost. Unfortunately this breaks ```pam```:
```
libtool: link: gcc -g -O2 -W -Wall -Wbad-function-cast -Wcast-align -Wcast-qual -Wmissing-declarations -Wmissing-prototypes -Wpointer-arith -Wreturn-type -Wstrict-prototypes -Wwrite-strings -Winline -Wshadow -Wl,--as-needed -Wl,--no-undefined -Wl,-O1 -o padout parse_l.o parse_y.o
parse_y.o: In function `memset':
/nix/store/cbr1j6vv0zss8x4dkv9i2rqqlwkc8fp9-glibc-2.26-131-dev/include/bits/string_fortified.h:67: undefined reference to `__warn_memset_zero_len'
collect2: error: ld returned 1 exit status
```
This is seems to be due to glibc being compiled with bootstrap-gcc which is version 7.3. I haven't figured out how to overcome this.

Does anybody have suggestions how I can compile packages with a different compiler?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38552
