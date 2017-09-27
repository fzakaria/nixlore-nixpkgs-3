From: "forGGe" <forGGe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Wed, 27 Sep 2017 21:50:15 +0000
Message-ID: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877
X-GitHub-Login: forGGe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Clang, when specified as a dependency in `buildInputs` breaks G++ linkage, by introducing unrecognized flags for GNU linker via `NIX_CXXSTDLIB_LINK` environment variable.

### Steps to reproduce

1. Create `shell.nix`:

   ```
   { pkgs ? import <nixpkgs> {} }:

   pkgs.stdenv.mkDerivation rec {
       name = "clang_with_gcc_test";
       buildInputs = [ pkgs.gcc6 pkgs.clang ];
   }
   ```2. Launch shell:

    ```
   nix-shell ./shell.nix
   ```
3. Try to compile test C++ program:

    ```
    $ echo "int main() { }" > test.cpp && g++ test.cpp    
    ```
4. Observe output:

   ```
   g++: error: unrecognized command line option ‘-stdlib=libstdc++’; did you mean ‘-static-libstdc++’?
   ```
## Technical details

Seems that it is a clang's setup hook that exposes that flag:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/4/libc++/setup-hook.sh#L3

So, issue can be workarounded either by removing Clang from `buildInputs`, or adding own hook to `shell.nix`:
```
shellHook = ''
    export NIX_CXXSTDLIB_LINK=""
'';
```
* System: ArchLinux:

  ```
  $ uname -a
  Linux Shakuras 4.12.12-1-ARCH #1 SMP PREEMPT Sun Sep 10 09:41:14 CEST 2017 x86_64 GNU/Linux       
  ```
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre116475.d757d8142e
* Sandboxing enabled: no

P.S.

Thanks to @rasendubi for helping me figure out why it behaves like that!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29877
