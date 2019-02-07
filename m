From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to override package used by module?
Date: Thu, 07 Feb 2019 00:09:32 +0000
Message-ID: <55366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55366
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The NixOS manual [documents](https://nixos.org/nixos/manual/index.html#sec-replace-modules) how to replace a module with the equivalent from `nixos-unstable`, but it says

> This only overrides the module definition, this won't use postgresql from nixos-unstable unless explicitly configured to do so.

However it doesn't document the appropriate way to actually use postegresql from nixos-unstable.

It turns out that the postgresql module specifically exposes a configuration option to set the package it uses, but most of the modules I've looked at don't do this, and I'm not aware of any way override the `pkgs` set passed into the module (AFAIK it's the exact same `pkgs` set passed into the top-level `configuration.nix`).

The approach I've taken locally is to write something like
```nix
# configuration.nix
{ config, pkgs, ... }:

let
  nixos-unstable = import <nixos-unstable> {
    # Include the nixos config when importing nixos-unstable
    # But remove packageOverrides to avoid infinite recursion
    config = removeAttrs config.nixpkgs.config [ "packageOverrides" ];
  };
in
{
  disabledModules = [ "programs/fish.nix" ];
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      # Override the fish module
      <nixos-unstable/nixos/modules/programs/fish.nix>
    ];

  # Override select packages to use the unstable channel
  nixpkgs.config.packageOverrides = pkgs: {
    fish = nixos-unstable.fish;
  };

  # Enable Fish
  programs.fish.enable = true;

  # ...
}
```
However it's not clear to me if this is actually the best way to accomplish this.

Whatever the best way is, it would be great to have this actually documented somewhere (ideally in the previously-linked "Replace Modules" section).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55366
