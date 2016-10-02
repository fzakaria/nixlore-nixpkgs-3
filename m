From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] Separate NixOS lib and nixpkgs lib
Date: Sun, 02 Oct 2016 07:41:33 +0000
Message-ID: <19153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19153
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This was motivated by this [comment](https://github.com/NixOS/nixpkgs/pull/18142#issuecomment-249539602).

The ultimate goal of this PR is to be able to include NixOS lib functions in an easy manner for custom projects, eg `with import <nixpkgs/nixos>; lib....`.
An other objective is to have a clearer separation between nixos and nixpkgs functions.

Until now, only nixpkgs had a lib, and NixOS related functions were part of this lib, directly called via `imports` (eval-config) or directly defined in files (test related functions).

For a better separation and cleaner namespaces, this PR create a new lib to nixos, that can be called with `with import <nixpkgs/nixos/lib>; ...` or `with import <nixpkgs/nixos>; lib....` and move the functions that has nothing to do with nixpkgs in the nixos library.

This is a work in progress, and this aims to be as much backward compatible as possible.
### nixpkgs lib side

`options`, `types`, `modules` have moved to nixos lib, but each file (`lib/options.nix`, ...) is still present to not break any direct imports (eg, `import <nixpkgs/lib/options.nix>`) that users might have in their setups.

The nixos lib, can be accessed via the `lib.nixos` namespace. So if options functions must be used in nixpkgs context, they can be accessed with `lib.nixos.options`.
Note that there is no trace of usage of options, types and modules in the nixpkgs only source, so the new namespace _should_ not break things.
### nixos lib side

A lib top level attribute was added to ./nixos that can be used with "with import <nixpkgs/nixos>; lib..." or "with import <nixpkgs/nixos/lib>;".
This lib includes previous nixpkgs lib `options`, `types` and `modules`.
The nixpkgs lib is in the namespace `lib.nixpkgs` **AND** at top-level.

This is the `lib` that is used in the module system, so having nixpkgs lib at top level is required to not break modules code that expect nixpkgs lib functions to be accessible from lib.

---

This is in early state and will require more extensive testing to be sure nothing break it is much backward compatible as possible before being mergeable.

In current state, this can build the manual and a simple config via VM.

Feedback is welcomed.

---

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19153
base-commit: 624dbfa5cd32e7468de3ab4d380b528739553d92
