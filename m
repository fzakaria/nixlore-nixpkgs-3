From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't use getHaskellBuildInputs with buildFromSdist
Date: Tue, 14 Aug 2018 10:01:54 +0000
Message-ID: <45018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45018
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to use `haskell.lib.getHaskellBuildInputs` on a package that has been configured with `haskell.lib.buildFromSdist`, but this causes an evaluation error.

### Steps to reproduce
```                                                                                                                                                              
Welcome to Nix version 2.0.4. Type :? for help.

nix-repl> (import <nixpkgs> {}).haskellPackages.aeson
«derivation /nix/store/g7sjrp96d6b2g18qphrs4fy2693csw6m-aeson-1.2.4.0.drv»

nix-repl> (with (import <nixpkgs> {}); haskell.lib.buildFromSdist haskellPackages.aeson) 
«derivation /nix/store/b2wwd3k64w8pwifz2hcqaj6fwy93zfs3-aeson-1.2.4.0.drv»

nix-repl> (with (import <nixpkgs> {}); haskell.lib.getHaskellBuildInputs haskellPackages.aeson)  
{ allPkgconfigDepends = [ ... ]; haskellBuildInputs = [ ... ]; otherBuildInputs = [ ... ]; propagatedBuildInputs = [ ... ]; systemBuildInputs = [ ... ]; }

nix-repl> (with (import <nixpkgs> {}); haskell.lib.getHaskellBuildInputs (haskell.lib.buildFromSdist haskellPackages.aeson))
error: attribute 'override' missing, at /nix/store/0gf3g0xq14iy9msaiwqdh48wjn7v0hw5-nixos-18.03.132915.d6c6c7fcec6/nixos/pkgs/development/haskell-modules/lib.nix:37:2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45018
