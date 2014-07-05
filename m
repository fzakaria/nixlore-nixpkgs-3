From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Read-only etc
Date: Sat, 05 Jul 2014 22:49:30 +0000
Message-ID: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For purity, `/etc` should consist only of automatically-generated files and symlinks into the nix store, and be managed only by the NixOS tools. There should thus be no reason for a user to edit these files. To enforce this policy, `/etc` should be remounted read-only after late boot, similar to `/nix/store`.

This conflicts with the currently-common practice of editing `/etc/nixos/configuration.nix`. I propose to deprecate this file and instead require specifying the configuration file as an argument to `nixos-rebuild`. `/etc/nixos/configuration.nix` can be removed or changed to a symlink into the nix store pointing to the config file in use and its dependencies (including e.g. the nixpkgs tree)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3192
