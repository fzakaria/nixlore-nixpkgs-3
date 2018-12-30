From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding gtk2hs-buildtools through overrides is not complete
Date: Sun, 30 Dec 2018 19:06:15 +0000
Message-ID: <48891.c450580414@nixpkgs.nixlore.dev>
In-Reply-To: <48891@nixpkgs.nixlore.dev>
References: <48891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48891#issuecomment-450580414
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved it like this:

```nix
{
    haskellPackages = super.haskellPackages.override {
      overrides = self: hsuper: rec {
        gtk2hs-buildtools = overrideCabal hsuper.gtk2hs-buildtools (_: {
          patches = [
            ./patches/gtk2hs-buildtools/ghc-8.6.1.patch
          ];
        });
        buildHaskellPackages = hsuper.buildHaskellPackages // { inherit gtk2hs-buildtools; };
      };
    };
}
```

The patch I'm using is based on the one from @Fuuzetsu at https://github.com/gtk2hs/gtk2hs/issues/254. I'll attach it.
