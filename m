From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compilation changes have made undocumented, breaking changes to NixOS
Date: Fri, 07 Sep 2018 15:04:29 +0000
Message-ID: <46320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46320
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It used to be possible to build a NixOS system on a macOS machine via:
```nix
import <nixpkgs/nixos> {
  configuration = {
    nixpkgs.system = "x86_64-linux";
  };
}
```
however, this now errors when evaluating pkgsi686Linux due to an assertion on line 156 of pkgs/top-level/stage.nix.

Searching the docs / changelogs for how to fix this turned up nothing, so I asked on IRC. The solution (thanks to Clever) was replace to do this instead:
```nix
import <nixpkgs/nixos> {
  configuration = {
    nixpkgs.localSystem.system = "x86_64-linux";
    imports = [ ./extra.nix ];
  };
}
```
This made some progress, but because I also re-imported a second nixpkgs inside of my NixOS configuration using this common idiom:
```nix
{ pkgs, config, ... }:
let
  otherpgks = import <otherpkgs> {
    # ...
    inherit (config.nixpkgs) system;
  };
in { 
 # ...
}
```
I now get an extensive error about not being able to coerce a set to a string.

My initial intuition was to fix it like I fixed nixpkgs:
```nix
{ pkgs, config, ... }:
let
  otherpgks = import <otherpkgs> {
    # ...
    inherit (config.nixpkgs) localSystem;
  };
in { 
 # ...
}
```
but the change to NixOS is not evidently paired with a change in Nixpkgs, so I got further help from Clever and settled on:
```nix
{ pkgs, config, ... }:
let
  otherpgks = import <otherpkgs> {
    # ...
    inherit (config.nixpkgs.localSystem) system;
  };
in { 
 # ...
}
```
This should probably get at least some release notes.

---

`forceSystem` is also not behaving the way it did in 18.03, which should probably also get a release note.

It used to be possible to use `pkgs.(forceSystem "x86_64-linux" "x86_64")` and have overlays retained, now it will do a reimport and lose overlays.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46320
