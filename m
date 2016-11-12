From: "hakuch" <hakuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opam: Broken external solver dependency renders installation unusable
Date: Sat, 12 Nov 2016 13:37:13 +0000
Message-ID: <20364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20364
X-GitHub-Login: hakuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The OCaml package manager (`opam`) depends on an external solver. When the `scons` package was updated, it changed the compiler configuration, and a dependent package (`gringo`) of the solver (`aspcud`) no longer compiled. The fix (https://github.com/NixOS/nixpkgs/pull/20086) uses a different monolithic package of the solver and its various tools (called "clingo") that for unknown reasons breaks `opam`:

```
[WARNING] External solver failed with inconsistent return value. Request saved to
          "/home/lukas/.opam/log/solver-error-24753-1.cudf"
[ERROR] External solver failure, please fix your installation and check /home/lukas/.opam/config
        and variable $OPAMEXTERNALSOLVER.
        You may also retry with option --use-internal-solver
```

### Steps to reproduce

Install `opam` and attempt to run `opam update`.

## Technical details

* System:
```
LSB Version:    :core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
Distributor ID: Fedora
Description:    Fedora release 24 (Twenty Four)
Release:        24
Codename:       TwentyFour
```
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `17.03pre95473.843cfd6`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20364
