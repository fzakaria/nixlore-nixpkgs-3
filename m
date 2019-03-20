From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building ISO takes excessive amounts of time+memory
Date: Wed, 20 Mar 2019 19:25:31 +0000
Message-ID: <57984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57984
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to build an ISO image, my system memory (~12GB) and swap space (~16GB) gets completely filled. The build seems to freeze on the following:

`evaluating file '/nix/store/*/nixos/lib/systems/platform.nix'`

### Steps to reproduce
Using the following system configuration (file named iso.nix):

    {config, pkgs, ...}:
    {
      imports = [
        <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix>
        <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
      ];

      nixpkgs.overlays = [
        (self: super: { inherit (super.pkgsi686Linux) grub2_efi; })
      ];
    }

Then run the following:

    nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.2, NixOS, 19.09pre173080.1222e289b50 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`

Appears to affect 19.03 channel as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57984
