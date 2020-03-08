From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell cabal multiple versions of same package
Date: Sun, 08 Mar 2020 12:44:41 +0000
Message-ID: <81889.c596201723@nixpkgs.nixlore.dev>
In-Reply-To: <81889@nixpkgs.nixlore.dev>
References: <81889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81889#issuecomment-596201723
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@idontgetoutmuch Here's a nix file that I think you'll be able to use:

```nix
let
  myHaskellPackageOverlay = self: super: {
    myHaskellPackages = super.haskellPackages.override {
      overrides = hself: hsuper: {
        mkDerivation = args: hsuper.mkDerivation (args // {
          doCheck = false;
          doHaddock = false;
          jailbreak = true;
        });

        random =
          let
            newRandomSrc = builtins.fetchGit {
              url = "https://github.com/idontgetoutmuch/random.git";
              rev = "023e812545d2fac849ae64058d64590a63d2fe89";
              ref = "avoid-name-clash";
            };
          in
          # you don't need dontCheck here because you already set it to false in the mkDerivation thing above
          hself.callCabal2nix "random" newRandomSrc {};

        splitmix =
          let
            splitmixSrc = builtins.fetchGit {
              url = "https://github.com/idontgetoutmuch/splitmix-1.git";
              rev = "1822b43149cd11ef4e5a0c1b2099b454cb0e6790";
              ref = "master";
            };
          in
          # no dontCheck or doJailbreak needed here either
          hself.callCabal2nix "splitmix" splitmixSrc { };
      };
    };
  };

  src = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/a81842b6994ce710ebad13303fde29438f610e8c.tar.gz";
    sha256 = "0ch8mnx4iicsh8j6a2a6sgdshbgn6wxhzgf35pnq72avc9pdf2xi";
  };

  nixpkgs = import src { overlays = [ myHaskellPackageOverlay ]; };
in
nixpkgs.buildEnv {
  name = "minimal";
  paths = [ nixpkgs.myHaskellPackages.random-fu ];
}
```

As far as I can tell, in the definition of `random`, you don't actually have to get `callCabal2nix` from a different Haskell package set.  In fact, I think this was the source of the error, since the random package ended up coming from a separate Haskell package set.

(Although I think I might have been the one that suggested this to you in another issue.  Maybe that was a mistake?  It looks like here using `callCabal2nix` from this same package set doesn't cause any problems.)
