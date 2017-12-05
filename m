From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make NixOS available first-class in NixPkgs
Date: Tue, 05 Dec 2017 16:58:44 +0000
Message-ID: <32354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32354
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building a NixOS configuration from a Nix expression is already possible, but the way the user should do it is non-obvious, hacky and error prone. (See 'Technical details')
I suggest we define a top level function in NixPkgs called `nixosConfig`.

As this is relevant to the overall architecture, I would like to know the opinion and advice of @edolstra and @nbp

Note that `/pkgs` currently only imports `/nixos` at https://github.com/NixOS/nixpkgs/blob/69698ec11cc0619d84b14764fa9e708fe7e7223c/pkgs/desktops/gnome-3/installer.nix#L6

## Technical details

The user is currently faced with the following choices:
 - How to import? `import <nixpkgs/nixos>` or `import (pkgs.path + "/nixos")`
 - Which file to import? `/nixos` or `nixos/lib/eval-config.nix`
and the following opportunities for mistakes:
 - `system` argument
 - `pkgs` argument

## Design

I suggest we define a function `pkgs.nixosConfig` that is a small wrapper around `nixos/lib/eval-config.nix`. Its responsibility is to
 - insert the right `pkgs` into the new NixOS configuration
 - override any impure inputs to `eval-config.nix`, like the `system` parameter (`builtins.currentSystem`)

## Implementation

The following definition works for my application in an overlay, but can probably be improved.

    nixosConfig = { modules, system ? super.system, baseModules ? null }:
      import (super.path + "/nixos/lib/eval-config.nix") ({
        inherit system modules;
        pkgs = self;
      } // (if baseModules == null then {} else { inherit baseModules; }));

I'll make a PR if you think this is a good idea.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32354
