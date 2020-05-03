From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Sun, 03 May 2020 05:43:04 +0000
Message-ID: <86496.c623058124@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-623058124
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout

I'm not sure what kind of override you had in mind. I've tried:
```nix
with import <nixpkgs> {};

{
  hedgehog_ghc865_disableLargeAddressSpace = (haskell.packages.ghc865.override {
    overrides = self: super: {
      ghc = super.ghc.override { disableLargeAddressSpace = true; };

      hedgehog = super.hedgehog.overrideAttrs (_: {
        preCheck = "ulimit -v 8388608"; # limit vram to 8gb
      });
    };
  }).hedgehog;

  hedgehog_ghc865_disableLargeAddressSpace_alt = (haskell.packages.ghc865.override {
    ghc = haskell.compiler.ghc865.override {
      disableLargeAddressSpace = true;
    };
    overrides = self: super: {
      hedgehog = super.hedgehog.overrideAttrs (_: {
        preCheck = "ulimit -v 8388608"; # limit vram to 8gb
      });
    };
  }).hedgehog;
}
```
but these two seem to evaluate to the same build:
```
% nix-instantiate test.nix -A hedgehog_ghc865_disableLargeAddressSpace -I nixpkgs=`pwd`
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/x90k7qfvl3rwvrwx5rji5brjdcpdpgic-hedgehog-1.0.2.drv
% nix-instantiate test.nix -A hedgehog_ghc865_disableLargeAddressSpace_alt -I nixpkgs=`pwd`
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/x90k7qfvl3rwvrwx5rji5brjdcpdpgic-hedgehog-1.0.2.drv
```
