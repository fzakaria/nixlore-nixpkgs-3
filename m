From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hnix-0.6.1 is broken in master
Date: Wed, 14 Aug 2019 14:31:52 +0000
Message-ID: <66623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66623
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `haskellPackage.these` package was updated to 1.0.1 recently and it is not compatible with hnix 0.6.1. Building in Nixpkgs 930659b10bc7c875fd49b1cdae21a631b429c25a:

```console
$ nix-build -A haskellPackages.hnix
…
[24 of 49] Compiling Nix.Value        ( src/Nix/Value.hs, dist/build/Nix/Value.o )
[25 of 49] Compiling Nix.Normal       ( src/Nix/Normal.hs, dist/build/Nix/Normal.o )
[26 of 49] Compiling Nix.Pretty       ( src/Nix/Pretty.hs, dist/build/Nix/Pretty.o )
[27 of 49] Compiling Nix.Effects      ( src/Nix/Effects.hs, dist/build/Nix/Effects.o )
[28 of 49] Compiling Nix.Value.Equal  ( src/Nix/Value/Equal.hs, dist/build/Nix/Value/Equal.o )

src/Nix/Value/Equal.hs:39:1: error:
    Could not find module ‘Data.Align’
    Perhaps you meant Data.Aeson (from aeson-1.4.4.0)
    Use -v to see a list of the files searched for.
   |
39 | import           Data.Align
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^
[29 of 49] Compiling Nix.Value.Monad  ( src/Nix/Value/Monad.hs, dist/build/Nix/Value/Monad.o )
[30 of 49] Compiling Nix.String.Coerce ( src/Nix/String/Coerce.hs, dist/build/Nix/String/Coerce.o )
[31 of 49] Compiling Nix.Convert      ( src/Nix/Convert.hs, dist/build/Nix/Convert.o )
[32 of 49] Compiling Nix.Eval         ( src/Nix/Eval.hs, dist/build/Nix/Eval.o )

src/Nix/Eval.hs:21:1: error:
    Could not find module ‘Data.Align.Key’
    Use -v to see a list of the files searched for.
   |
21 | import           Data.Align.Key                 ( alignWithKey )
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[39 of 49] Compiling Nix.Var          ( src/Nix/Var.hs, dist/build/Nix/Var.o )
[40 of 49] Compiling Nix.Thunk.Basic  ( src/Nix/Thunk/Basic.hs, dist/build/Nix/Thunk/Basic.o )
[41 of 49] Compiling Nix.Fresh        ( src/Nix/Fresh.hs, dist/build/Nix/Fresh.o )
[44 of 49] Compiling Nix.Fresh.Basic  ( src/Nix/Fresh/Basic.hs, dist/build/Nix/Fresh/Basic.o )
[46 of 49] Compiling Nix.XML          ( src/Nix/XML.hs, dist/build/Nix/XML.o )
[49 of 49] Compiling Paths_hnix       ( dist/build/autogen/Paths_hnix.hs, dist/build/Paths_hnix.o )
builder for '/nix/store/y3g6grbhbf4ss4v1icbq3lp51ikjrw2v-hnix-0.6.1.drv' failed with exit code 1
error: build of '/nix/store/y3g6grbhbf4ss4v1icbq3lp51ikjrw2v-hnix-0.6.1.drv' failed
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: haskellPackages.hnix
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66623
