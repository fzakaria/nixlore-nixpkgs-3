From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod-5.5.0.0 does not build with unstable
Date: Thu, 02 Jun 2016 14:23:27 +0000
Message-ID: <15922.c223307368@nixpkgs.nixlore.dev>
In-Reply-To: <15922@nixpkgs.nixlore.dev>
References: <15922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15922#issuecomment-223307368
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be failing because it has not been ported to `ghc-8.0.1` yet.

In `configuration.nix` I have:

``` nix
  nixpkgs.config.packageOverrides = pkgs: rec {
    # ...
    myHaskellEnv = pkgs.haskellPackages.ghcWithHoogle (
      haskellPackages: with pkgs.haskellPackages; [
        cabal-install
        ghc-mod
        hlint
        #pandoc
        #pandoc-citeproc
        stylish-haskell
      ]
    );
  };

  environment.systemPackages = with pkgs; [
    # ...
    myHaskellEnv
  ];
```

How should this be modified so that `ghc-7.10.3` is used instead of `ghc-8.0.1`?
