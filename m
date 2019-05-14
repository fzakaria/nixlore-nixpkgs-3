From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression in clang 8 package with regards to -cc1as parameters
Date: Tue, 14 May 2019 16:28:05 +0000
Message-ID: <61501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61501
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After updating to `19.09pre178260.190727db4ea (Loris)`, the [Zig](https://ziglang.org/) self-hosted compiler fails to build from source using the nixpkgs clang package (although it works fine with clang built from source).

This is a regression, which did not exist in a previous version of the clang/llvm 8 nixpkgs package.

### Steps to reproduce
```nix
with import <nixpkgs> {}; {
  tmpAoeu = stdenv.mkDerivation {
    name = "tmpAoeu";

    hardeningDisable = [ "all" ];
    buildInputs = [
      cmake
      llvmPackages_8.clang-unwrapped
      llvm_8
    ];
  };
}
```
```
$ nix-shell the_above_file.nix
$ git clone https://github.com/ziglang/zig
$ mkdir zig/build
$ cd zig/build
$ cmake ..
$ make
./zig -cc1as -triple x86_64-unknown-linux-gnu a.s
```
Expected output, and the output you get if you use llvm/clang built from source:
```
clang -cc1as: error: error reading 'a.s'
```
Actual output:
```
clang -cc1as: error: unknown target triple 'unknown', please use -triple or -arch
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.09pre178260.190727db4ea (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(andy): `""`
 - channels(root): `"nixos-19.09pre178260.190727db4ea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
cc @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61501
