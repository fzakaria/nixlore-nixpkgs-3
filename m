From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: addExtraLibrary, addExtraLibraries does not preserve haskell's .env derivation
Date: Tue, 22 Mar 2016 21:01:27 +0000
Message-ID: <14127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14127
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When creating a `shell.nix` file, haskell gives you a handy `my-project.env` derivation that spins up a development environment without first compiling `my-project`.

E.g. 

``` nix
let
  drv = haskellPackages.callPackage ./. {};
in
  if pkgs.lib.inNixShell
  then drv.env # nifty!
  else drv
```

Unfortunately modifying the original derivation with `addExtraLibrary` causes the derivation to once again compile everything from scratch. I.e.

``` nix
let
  drv = haskellPackages.callPackage ./. {};
in
  if pkgs.lib.inNixShell
  then (pkgs.haskell.lib.addExtraLibrary haskellPackages.foreign-store drv).env
  else drv
```

...causes `my-project` to compile...

```
$ nix-shell --run 'cabal repl --ghc-options="-package foreign-store-0.2"'
these derivations will be built:
  /nix/store/fkyly4sx4iaish9aiwljr1z1k3ivjd5b-my-project-0.0.4.drv
  /nix/store/x3i26gmblcaj5l869sfm46rw05d0lipc-ghc-7.10.3.drv
```

...instead of simply dropping me into an environment with `my-project`'s dependencies and `foreign-store` tacked on. I would hope to see this instead:

```
$ nix-shell --run 'cabal repl --ghc-options="-package foreign-store-0.2"'
these derivations will be built:
  /nix/store/hsmn1245fqh38l17g698fmzhz9x52lgr-interactive-my-project-0.0.4-environment.drv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14127
