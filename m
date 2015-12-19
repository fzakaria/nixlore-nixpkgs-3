From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ldWrapper tries to call non-existent binary when cross compiling
Date: Sat, 19 Dec 2015 16:51:15 +0000
Message-ID: <11834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11834
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an environment with `clang.override {binutils = binutils.override{cross.target = "arm-none-eabi";}` `clang-wrapper/bin/ld` tries to call `binutils-arm-none-eabi/bin/ld` when the file is actually located at `binutils-arm-none-eabi/bin/arm-none-eabi-ld`.

I'm not entirely sure that I'm going about this the right way, please let me know if there's a better way to cross compile with clang.
## To reproduce:

`default.nix`
``` nix
with import <nixpkgs> { };

let
  crossSystem = {
    config = "arm-none-eabi";
  };
  binutils-cross = (binutils.override {cross = crossSystem;});
in

stdenv.mkDerivation rec {
  name = "bug";
  version = "0.0.1";

  buildInputs = [
    (clang.override {binutils = binutils-cross;})
    binutils-cross
    ];
}
```
`main.c`
``` C
int main(){}
```
### Run
```
nix-shell --pure
clang main.c -target arm-none-eabi -march=armv6
```
Output:
```
/nix/store/4kgv92cb4p1q6lpf1q4cvhkk507n2253-clang-wrapper-3.6.2/bin/ld: line 166: /nix/store/6p37d9411wd09yba0ffw0qwxcbvgk0yx-binutils-2.23.1-arm-none-eabi/bin/ld: No such file or directory
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11834
