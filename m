From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: lts-2.21 failed to provide nats package
Date: Tue, 26 Jan 2016 10:15:39 +0000
Message-ID: <12622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12622
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. After recent upgrade, I've found that my config for lts-2.21 no longer works
```
{ config, pkgs, ... } :

{

  nixpkgs.config = {

    packageOverrides = pkgs: {

     lts221 = (pkgs.haskell.packages.lts-2_21.override {
        overrides = config.haskellPackageOverrides or (self: super: {});
      }).ghcWithPackages (self: [ self.cabal-install  self.hashable self.nats ]);

      haskell710 = (pkgs.haskell.packages.ghc7102.override {
        overrides = config.haskellPackageOverrides or (self: super: {});
      }).ghcWithPackages (self: [ self.cabal-install  self.hashable self.nats ]);

    };
  };
}

```
The error is
```
Configuring nats-1...
Setup: At least the following dependencies are missing:
hashable >=1.1 && <1.3
builder for ‘/nix/store/vnsiqds19r88d76391jn3xrlqaqmvqyg-nats-1.drv’ failed with exit code 1
error: build of ‘/nix/store/vnsiqds19r88d76391jn3xrlqaqmvqyg-nats-1.drv’ failed
```
which is very strange. If I remove `self.hashable self.nats` from lts2.21 environment, config builds. So, the problem is probably somewhere in lts-\* setups

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12622
