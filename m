From: "artempyanykh" <artempyanykh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell.packages.ghc822/844: Fix configuration and build of GHC822/844
Date: Wed, 13 Feb 2019 20:35:04 +0000
Message-ID: <55703.c463358137@nixpkgs.nixlore.dev>
In-Reply-To: <55703@nixpkgs.nixlore.dev>
References: <55703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55703#issuecomment-463358137
X-GitHub-Login: artempyanykh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti looks like after all I haven't completely figured it out. A couple things:
1. Unfortunately,  I couldn't figure out how to call `overrideAttrs` within configuration-ghc-xx, so I just moved relevant definitions to respective configuration files out of hackage-packages. Even then, it's not particularly clear why we need some special version-pinned packages in a specific ghc configuration (for instance yaml_0_11_.. is no longer a thing in 844 config) or if overrideAttrs is any clearer than just dropping a full derivation.
2. Cabal_1_24_2_0 in 822 compiles with one more patch for dependency constraint.
3. hackage-db-2_0_1 fails during compilation --- for some reason aeson doesn't have a dependency on contravarian in hackage-packages which it should have.
4. stack and hpack_0_31_1 in 844 (after removing non-working yaml dep) started to compile... and still are compiling after several hours. Will update later.

UPD: hpack_0_31_1 builds fine, but stack fails due to build failure of one of its dependencies:
```
These modules are needed for compilation but not listed in your .cabal file's other-modules:
Data.Algorithm.Diff
Data.Algorithm.DiffOutput
```
