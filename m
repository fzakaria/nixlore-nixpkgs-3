From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to propagate some binaries in haskell (bug ?)
Date: Thu, 04 Oct 2018 10:20:18 +0000
Message-ID: <47862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47862
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
ghcWithPackages doesn't seem to propagate correctly propagatedBuildInputs ? (this or I do something wrong but i looked fine to me).

### Steps to reproduce

I am trying to make ihaskell work with the jupyter service in a more straightforward way than now, the idea being to generate a ihaskell/kernel.json file and use load it in jupyter.service.
If I run
```
$ nix-shell -p 'haskellPackages.ghcWithPackages(p: with p; [ ihaskell ])' 
$ ihaskell install  --debug --prefix .
No Jupyter / IPython detected -- install Jupyter 3.0+ before using IHaskell.
ihaskell: 
Ran commands: 
which jupyter
which ipython

Exception: ExitFailure 1
```
so I've added in an overlay
```
  haskell = prev.haskell // {
    packageOverrides = hself: hprev: with prev.haskell.lib; rec {  

      ihaskell = overrideCabal (dontCheck hprev.ihaskell) ( drv: {
        executableToolDepends = [ prev.pkgs.jupyter ];
        executableHaskellDepends = [ prev.pkgs.jupyter ];
      });
    };
  }

```
This generates the same error but if I run
```
$ nix-shell -p haskellPackages.ihaskell
[nix-shell:~]$ jupyter
usage: jupyter [-h] [--version] [--config-dir] [--data-dir] [--runtime-dir]
               [--paths] [--json]
               [subcommand]
jupyter: error: one of the arguments --version subcommand --config-dir --data-dir --runtime-dir --paths is required
```
then jupyter is accessible.

## Technical details

I am at
```
commit 13b2903169f18ac98ed737effb36dabc48051978 (HEAD, channels/nixos-unstable)
Author: Jörg Thalheim <joerg@thalheim.io>
Date:   Mon Oct 1 12:08:02 2018 +0100

    alacritty: spell darwin platform correctly
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47862
