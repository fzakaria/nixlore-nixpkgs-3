From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.rdf4h : build failed on missing dependencies
Date: Wed, 29 Apr 2020 19:21:28 +0000
Message-ID: <86345.c621412341@nixpkgs.nixlore.dev>
In-Reply-To: <86345@nixpkgs.nixlore.dev>
References: <86345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86345#issuecomment-621412341
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried adding the following in `pkgs/development/haskell-modules/configuration-common.nix`:

```
  rdf4h = dontCheck (super.rdf4h.override { algebraic-graphs = self.algebraic-graphs_0_4; });
```

but algebraic-graphs_0_4 is missing.

I also tried

```
  rdf4h = dontCheck (super.rdf4h.override { 
    algebraic-graphs = pkgs.haskellPackages.callHackage "algebraic-graphs" "0.4" {};
  });
```

but I got the following error:

```
Configuring cabal2nix-2.15.2...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1022:20 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:475:12 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:6:8 in main:Main
Setup: Encountered missing or private dependencies:
Cabal ==3.2.*
```

I'm stuck here. Any help ?
