From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkShell: add builder
Date: Mon, 30 Oct 2017 15:53:51 +0000
Message-ID: <30975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For nix-shell-only scenarios, this is a small optimization to make it nicer such that:
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.stdenv.mkDerivation {
  name = "forced-to-add-but-i-dont-care";
  src = null; # irrelevant
}
```
Is simplified to:
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell { }
```
It also fails when trying to build it directly:
```
$ nix-build shell.nix
...
This derivation is only meant to be used in nix-shell, aborting
...
```
And finally, it supports the scenario where one wants to compose the shell with different inputs from various packages:
```nix
{ pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  mergeInputs = [ pkgs.hello pkgs.gnutar ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30975
base-commit: 02d361cea9d20fe4746092a9ced207b1d0dcd9e9
