From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Including llvm/Pass.h leads to compilation error on Darwin
Date: Fri, 25 Jan 2019 20:16:32 +0000
Message-ID: <54588.c457712315@nixpkgs.nixlore.dev>
In-Reply-To: <54588@nixpkgs.nixlore.dev>
References: <54588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54588#issuecomment-457712315
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line should work:
```
    ${pkgs.clang}/bin/clang++ -I${pkgs.libcxx}/include/c++/v1 -I${pkgs.llvm}/include -stdlib=libc++ -std=c++11 -c ${file} -o $out/test.o
```
You need to include:

- libcxx headers ```-I${pkgs.libcxx}/include/c++/v1```
- c++11 standard ```-stdlib=libc++```
Alternatively, you can let the setup hooks do it for you with:
```
let
  nixpkgsRev = "6ad1271a4c285500268f3315f3f519ff6bedb8e5";
  nixpkgs = builtins.fetchTarball "github.com/NixOS/nixpkgs/archive/${nixpkgsRev}.tar.gz";
  pkgs = import nixpkgs { system = "x86_64-darwin"; };

  file = pkgs.writeText "test.cpp" ''
    #include <llvm/Pass.h>
  '';
in
  pkgs.runCommand "compile" { nativeBuildInputs = [ pkgs.clang ]; } ''
    mkdir $out
    cd $out
    pwd
    clang++ -I${pkgs.llvm}/include -std=c++11 -c ${file} -o $out/test.o
  ''
```
This reflects a legitimate issue where you can't use C++ from stdenv without some additional dependencies. That is an open issue from #30670. There is some rationale for not including libcxx unless it is a dependency....

/cc @ericson2314
