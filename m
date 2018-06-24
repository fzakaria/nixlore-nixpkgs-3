From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Sun, 24 Jun 2018 12:23:01 +0000
Message-ID: <29877.c399752802@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-399752802
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixes it just partially (I'm on nixpkgs' master)
```
shell.nix:
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation rec {
    name = "clang_with_gcc_test";
    buildInputs = [ 
      pkgs.gcc6
      pkgs.llvmPackages.clang-unwrapped
      pkgs.llvmPackages.llvm
    ];
}

test/main.cpp
#include <iostream>
int main(int argc, char **argv) {
  std::cout << 42;
  return 0;
}

nix-shell shell.nix
[nix-shell:~/dev/cpp]$ clang++ test/main.cpp 
test/main.cpp:1:10: fatal error: 'iostream' file not found
#include <iostream>
         ^~~~~~~~~~
1 error generated.
```
g++ works correctly and compiles the example.
