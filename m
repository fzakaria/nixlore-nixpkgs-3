From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod does not build with ghc-8.0.1 in NixOS unstable
Date: Fri, 05 Aug 2016 14:28:21 +0000
Message-ID: <17534.c237865264@nixpkgs.nixlore.dev>
In-Reply-To: <17534@nixpkgs.nixlore.dev>
References: <17534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17534#issuecomment-237865264
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar it works now with the following in `configuration.nix`:

``` nix
nixpkgs.config.packageOverrides = pkgs: rec {
    haskell = pkgs.callPackage /alt/nixpkgs/pkgs/top-level/haskell-packages.nix { };
    haskellPackages = haskell.packages.ghc801;
    myHaskellEnv = haskellPackages.ghcWithPackages (
      haskellPackages: with haskellPackages; [
        ghc-mod
        # ...
      ]
    );
}
environment.systemPackages = with pkgs; [
  myHaskellEnv
  # ...
];
```

Rebuilding the system downloads the binary for `ghc-mod-5.6.0.0` from the cache.

By the way, is this a good way of testing from a local copy of the repository?
