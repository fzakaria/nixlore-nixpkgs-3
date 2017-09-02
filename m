From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing symbols to cpp template instantiation
Date: Sat, 02 Sep 2017 16:04:02 +0000
Message-ID: <28896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28896
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The problem is that after compilation of a cpp source file, the symbol to an instantiated template function is missing.
This is probably a gcc/cpp compiler issue but since the behaviour is different between Fedora and Nix it might also be a Nix problem.

I tried it on Fedora with gcc 5.3.1 and Nix 5.4.0.
On Fedora the symbol is in the created object file but in Nix it's missing.

### Steps to reproduce

With the following derivation it can be simply reproduced by putting it into the file _test.nix_ and running the build via `nix-build test.nix`
````
let
  nixpkgsRev = "227697bc67b8228c454752d70a0b67071176b1e6";
  nixpkgs = builtins.fetchTarball "github.com/NixOS/nixpkgs/archive/${nixpkgsRev}.tar.gz";
  pkgs = import nixpkgs {};

  file = pkgs.writeText "test.cpp" ''
    template <typename T>
    int foo15372(int value)
    {
        return value;
    }
    void test15372b()
    {
        int t = foo15372<int>(1);
    }
  '';
in
  pkgs.runCommand "compile" {} ''
    mkdir $out
    cd $out
    pwd
    ${pkgs.gcc5}/bin/gcc -c ${file} -o $out/test.o
    ${pkgs.binutils}/bin/readelf -sW $out/test.o | grep foo15372
  ''
````

As can be seen the build fails because readelf can't find the symbol to the template function foo15372 in the resulting object file.
I can fix it by inserting a template specialization after the template function declaration `template int foo15372<int>(int value);`

But on Fedora this isn't needed, at least with gcc 5.3.1.
The same applies to virtual functions as can be seen when compiling the code of https://github.com/dlang/dmd/blob/v2.075.1/test/runnable/extra-files/cppb.cpp and searching for _dummy_ in the resulting object file.

## Technical details

* System: Nix on Fedora
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09pre112229.e619ace733"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28896
