From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [replace] doesn't replace in rustBuildPackage
Date: Thu, 26 Jan 2017 17:50:14 +0000
Message-ID: <22177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22177
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `[replace]` section of `Cargo.toml` is not handled by `buildRustPackage`, which issues the following warning (in my case, when replacing package `ring:0.6.2` with a local version):
```
warning: package replacement is not used: https://github.com/rust-lang/crates.io-index#ring:0.6.2
```
That section can be used to override a package with some locally fixed package.

This is not a big problem until one tries to quickly fix a bug in a dependency and `nixops` it into production.

### Steps to reproduce

Create a crate with the following `src/main.rs`:
```
extern crate ring;
fn main() {}
```
Clone `http://github.com/briansmith/ring` at the root of the crate.
And the following lines in `Cargo.toml`:
```
ring = "0.6.2"

[replace]
ring:0.6.2 = { path = "ring" }
```
Now package it with `rustBuildPackage`. The replacement is ignored.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
16.09.1515.89c567c (Flounder)

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.6

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.03pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22177
