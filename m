From: "c0c0n3" <c0c0n3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Sun, 02 Apr 2017 18:03:16 +0000
Message-ID: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570
X-GitHub-Login: c0c0n3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I try to generate `fileSystems` mount point attributes dynamically, Nix bombs out with an "infinite recursion encountered" message.

### Steps to reproduce
Run `nixos-rebuild build` on this configuration:

    { config, lib, pkgs, ... }:
    with lib;
    {
      imports = [ /etc/nixos/hardware-configuration.nix ];

      # Create a user.
      users.users.sillyb = {
        isNormalUser = true;
      };

      # Try to dynamically generate mount points for the above user given a
      # list of directory names.
      fileSystems = let
        # Inputs.
        dirNames = [ "d1" "d2" ];

        # Helper function to make a mount point attribute out of a directory
        # name. Mounting each directory in our user's home.
        mountRoot = config.users.users.sillyb.home;
        mount = d: {
          "${mountRoot}/${d}" = {
            fsType = "vboxsf";
            device = "${d}";
          };
        };
      in
        # Generated mount points.
        foldl (ms: d: ms // (mount d)) {} dirNames;

    }

If it helps, this code used to work in 16.09.

## Technical details

* System: NixOS 17.03.873.0c041520c3 (Gorilla) running as a VirtualBox 5.1.14 guest)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.873.0c041520c3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24570
