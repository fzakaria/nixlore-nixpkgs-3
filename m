From: "nrolland" <nrolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-ng: hoogleLocal support
Date: Thu, 16 Apr 2015 13:17:59 +0000
Message-ID: <5908.c93731739@nixpkgs.nixlore.dev>
In-Reply-To: <5908@nixpkgs.nixlore.dev>
References: <5908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5908#issuecomment-93731739
X-GitHub-Login: nrolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could access a hoogle working database by creating the following derivation using the official nixpkgs. I dont know if there is a simpler way to enable this simply for newcomers.
```
  {
    packageOverrides = pkgs : let self = pkgs.pkgs; in rec {

    hsEnv = pkgs.haskell-ng.packages.ghc784.ghcWithPackages (p: with p;
            (haskellDev p) 
            ++(myPackages p) 
            # add more packages here
            );
    hsEnvHoogle = withHoogle hsEnv;

    withHoogle = haskellEnv: with pkgs.haskellngPackages;
     import <nixpkgs/pkgs/development/libraries/haskell/hoogle/local.nix> {
      stdenv = pkgs.stdenv;
      inherit hoogle rehoo ghc;
      packages = haskellEnv.paths;
    };
  };
}
```
