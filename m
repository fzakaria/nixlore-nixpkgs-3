From: "umbertov" <umbertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No -lgfortran when gcc and gfortran are installed
Date: Tue, 14 Feb 2023 14:59:17 +0000
Message-ID: <61736.c1429882762@nixpkgs.nixlore.dev>
In-Reply-To: <61736@nixpkgs.nixlore.dev>
References: <61736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61736#issuecomment-1429882762
X-GitHub-Login: umbertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for necrobumping, but 4 years later i stumbled upon this issue.

I have been trying to cross-compile OpenBLAS inside a `nix-shell` and had the issue of the `-lgfortran` switch causing failures in compilation when both aarch64 gcc8 & gfortran8 are in the `nativeBuildInputs`.

I figured out that a shell with all of `aarch64-unknown-linux-gcc`, `aarch64-unknown-linux-g++` and `aarch64-unknown-linux-gfortran` can be obtained by doing so:
```nix
let 
    ...
     crosspkgs = import (builtins.fetchGit {
         name = "any-name";                                                 
         url = "https://github.com/NixOS/nixpkgs/";                       
         ref = "refs/heads/nixos-22.11";                     
         rev = "4d2b37a84fad1091b9de401eb450aae66f1a741e";                                           
     }) { 
         crossSystem = { config = "aarch64-unknown-linux-gnu"; }; 
    };
    crossGfortran = crosspkgs.buildPackages.wrapCC (crosspkgs.buildPackages.gcc8.cc.override {
          name = "gfortran";
          langFortran = true;
          langCC = true;
          langC = true;
          profiledCompiler = false;
      });
in
pkgs.stdenvNoCC.mkDerivation {
    nativeBuildInputs = [
        crossGfortran
        crossGfortran.cc
       # more dependencies...
  ];
}
```

Leaving this here so that either this is useful to future adventurers, or someone with more experience tells me whether there's a better way for this, or there are unforeseen problems with this approach.

For reference, my initial problematic `shell.nix` was something like:
```nix
let 
    ...
     crosspkgs = import (builtins.fetchGit {
         name = "any-name";                                                 
         url = "https://github.com/NixOS/nixpkgs/";                       
         ref = "refs/heads/nixos-22.11";                     
         rev = "4d2b37a84fad1091b9de401eb450aae66f1a741e";                                           
     }) { 
         crossSystem = { config = "aarch64-unknown-linux-gnu"; }; 
    };
in
pkgs.stdenvNoCC.mkDerivation {
    nativeBuildInputs = [
      crosspkgs.buildPackages.gfortran8
      crosspkgs.buildPackages.gfortran8.cc
      crosspkgs.buildPackages.gcc8
      # more dependencies...
  ];
}
```
I think the issue was that both `crosspkgs.buildPackages.gcc8` and `crosspkgs.buildPackages.gfortran8`  provide the `aarch64-unknown-linux-ld` binary, and one would shadow the other, causing this unexpected behaviour.
