From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing with more than one nixos channel fails
Date: Sat, 30 Mar 2019 14:23:26 +0000
Message-ID: <58585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58585
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to use `nixos-install` with more than one nixos channel, installation will fail.
The same does not happen when adding just the `nixos-unstable` channel.

[This](https://github.com/NixOS/nixpkgs/blob/5c669af4abd5c5cd6842b6e6d5831f28e7f6351d/nixos/modules/installer/tools/nixos-install.sh#L108-L122) is the relevant part in the install script.

### Steps to reproduce
1. Boot from live image
1. `nix-channel --add https://nixos.org/channels/nixos-19.03 nixos-1903`
1. `nix-channel --update`
1. `nixos-generate-config --root /mnt`
1. `nixos-install --root /mnt`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0, NixOS, 18.09.2436.395a543f360 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2436.395a543f360, nixos-1903-19.03beta171840.23fd1394dc6, nixos-unstable-19.09pre173349.07b42ccf2de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58585
