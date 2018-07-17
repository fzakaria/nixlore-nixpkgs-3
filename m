From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Tue, 17 Jul 2018 07:37:25 +0000
Message-ID: <43498.c405489184@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405489184
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer,

> I wonder how many overrides you consider reasonable?

1. Bugs in upstream's Cabal files should be fixed *upstream*. I would much rather have invested all those hours our contributors spent figuring out overrides in Nixpkgs into communication with upstream to make sure they fix their builds. It's particularly important to get @sol on board because the user manual for `hspec-discover` actually recommends the bad practice of assuming that depending on the `hspec` library will install the `hspec-discover` tool, too.

2. I am not particularly enthusiastic about the StrictDeps patch because it is a kludge. That change is intended to mitigate the effects of the ARG_MAX issue, but in the process it creates a ton of new issues. StrictDeps is not the proper fix for ARG_MAX. The proper solution is to remove all Haskell packages from `buildInputs` and to compute the dependency closure statically, inNix, instead of letting the generic builder's shell code to do it at run-time. It makes no sense that Haskell packages show up in any environment variables because Cabal doesn't use them anyway.

3. If it turns out that StrictDeps is desirable for some reason other than to patch up "ARG_MAX" -- which remains to be seen --, then the proper fix for the missing `hspec-discover` dependency is to add code into `cabal2nix`, i.e. at https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L22, that adds the appropriate dependency into the derivation every time a dependency on the `hspec` library is discovered.
