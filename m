From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Including llvm/Pass.h leads to compilation error on Darwin
Date: Fri, 25 Jan 2019 19:53:24 +0000
Message-ID: <54588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54588
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Including llvm/Pass.h leads to compilation error:
```
In file included from /nix/store/wlf4c6pcqgvfin1ycvwrlcn183iham53-test.cpp:1:
/nix/store/v2cy85wwsr664hc0s9njqyjm4byrgkgg-llvm-5.0.2/include/llvm/Pass.h:32:10: fatal error: 'string' file not found
#include <string>
         ^~~~~~~~
```
### Steps to reproduce

Copy the following into `test.nix` and run with `nix-build test.nix`.
```
let
  nixpkgsRev = "6ad1271a4c285500268f3315f3f519ff6bedb8e5";
  nixpkgs = builtins.fetchTarball "github.com/NixOS/nixpkgs/archive/${nixpkgsRev}.tar.gz";
  pkgs = import nixpkgs {};

  file = pkgs.writeText "test.cpp" ''
    #include <llvm/Pass.h>
  '';
in
  pkgs.runCommand "compile" {} ''
    mkdir $out
    cd $out
    pwd
    ${pkgs.clang}/bin/clang++ -I${pkgs.llvm}/include -stdlib=libc++ -c ${file} -o $out/test.o
  ''
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

system: "x86_64-darwin"
host os: Darwin 17.7.0, macOS 10.13.6
multi-user?: yes
sandbox: no
version: nix-env (Nix) 2.0.2
channels(root): "nixpkgs-18.03-darwin"
channels(thomad): "nixpkgs-18.03-darwin"
nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54588
