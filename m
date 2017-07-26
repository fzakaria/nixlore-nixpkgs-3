From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages: ihaskell cannot load files dynamically
Date: Wed, 26 Jul 2017 14:03:09 +0000
Message-ID: <27659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27659
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

IHaskell built with nixpkgs cannot load Haskell source files or dynamically defined modules as per https://github.com/gibiansky/IHaskell/issues/728. IHaskell built using Stack's Nix integration seems to work fine. Is there a GHC option I need to set in the builder?


### Steps to reproduce

1. Build IHaskell using [release.nix](https://github.com/gibiansky/IHaskell/blob/b1a13244228ac209d85c8d113fc73a2e616fd202/release.nix)
1. Open the resulting IHaskell notebook
1. Define an inline module and attempt to use it as per https://github.com/gibiansky/IHaskell/issues/728

## Technical details

* System: 17.03.1506.b6f05ca54d (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 17.03.1506.b6f05ca54d
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27659
