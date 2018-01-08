From: "noobpurple" <noobpurple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub on nix-17.09 and nix-unstable doesn't respect efiSupport
Date: Mon, 08 Jan 2018 02:56:46 +0000
Message-ID: <33593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33593
X-GitHub-Login: noobpurple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to rebuild NixOS with Grub2 and EFI support enabled on my desktop, it tries to install with the i386-pc target, which obviously fails. I tried this with both nix-17.09 and nix-unstable, same result. I already installed it with systemd-boot as the manual says, but I'd prefer grub because of themeing and os-prober.


### Steps to reproduce
In my configuration.nix,

boot.loader.efi.canTouchEfiVariables = true;
boot.loader.grub.enable = true;
boot.loader.grub.device = "/dev/sdc";
boot.loader.grub.efiSupport = true;

Running `nixos-rebuild switch` goes through everything fine until grub tries to install.
It says "Installing for i386-pc platform" before spitting out an error becaues I don't have a BIOS boot  partition.

## Technical details

- system: `"x86_64-linux"`
- host os: `Linux 4.9.73, NixOS, 17.09.2594.af6aacddc18 (Hummingbird)`
- multi-user? `no`
- sandbox: `yes`
- version: `nix-env (Nix) 1.11.16`
- channels(root): `"nixos-18.03pre124015.f59a0f7f1a6"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33593
