From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Mon, 18 Nov 2019 05:18:44 +0000
Message-ID: <73443.c554855698@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554855698
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, also, one more thing:

It sounds like you're getting an error when building with `cabal`, but what if you just build with nix?

Instead of

> ```console
> $ nix-shell -E 'with import <nixpkgs> {overlays=[(import ./ghc865ife-overlay.nix)];}; haskellPackages.shellFor {packages=p: [p.websockets];}'
> ```
what about
```console
$ nix-build -E 'with import <nixpkgs> {overlays=[(import ./ghc865ife-overlay.nix)];}; haskellPackages.websockets'
```
Does that work?

----------------------------------------------------------------------------------------------------------------------

Also, just a small comment on your approach, but it might be easier to override one of the existing package sets than to create your own (I haven't tested this exact code, but I think something like this should work):
```nix
  haskellPackages865ife = super.haskell.packages.ghc865.override {
    # this might not need to be overridden
    buildHaskellPackages = super.buildPackages.haskell.packages.ghc865ife;
    ghc = compiler865ife;
  };
```
That way you also wouldn't have to redefine `callPackage`.
