From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hakyll: remove outdated patch.
Date: Fri, 27 Sep 2019 00:23:21 +0000
Message-ID: <69095.c535732515@nixpkgs.nixlore.dev>
In-Reply-To: <69095@nixpkgs.nixlore.dev>
References: <69095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69095#issuecomment-535732515
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjhoy

Here's a script that you can use with `nix-build` to apply the fix from this PR and build hakyll.  Although this didn't build on my 19.09 system, so you may need to bump the version of hakyll as well:
```nix
with (import <nixpkgs> {});

let
  haskellPackagesWithHakyll =
    haskellPackages.override {
      overrides = hself: hsuper: {
        hakyll =
          haskell.lib.markUnbroken
            ( if stdenv.isDarwin
              then
                haskell.lib.dontCheck (haskell.lib.overrideCabal hsuper.hakyll (drv: {
                  testToolDepends = [];
                }))
              else hsuper.hakyll
            );
      };
    };
in

haskellPackagesWithHakyll.hakyll
```
Although you'll have to adapt this slightly for use in `config.nix`.  You can find out how to do that in the nixpkgs manual (or maybe it was the nix manual?).  The haskell section in the nixpkgs manual also describes multiple ways of overriding Haskell packages.  You might find that interesting.
