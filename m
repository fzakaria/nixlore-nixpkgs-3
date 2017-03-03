From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reconfiguring Nixos creates unbootable generation
Date: Fri, 03 Mar 2017 22:41:10 +0000
Message-ID: <23467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23467
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

"Upgrading" from unstable channel to stable-17.03. Successful, until I boot into said new generation:

> Error loading "\efi\nixos\yx3dsrdsb0syqskmqn2ddrmnlcd3q1bg-linux-4.9.13-bzImage.efi: Not Found"
> Failed to execute Nixos (\efi\nixos\yx3dsrdsb0syqskmqn2ddrmnlcd3q1bg-linux-4.9.13-bzImage.efi): Not Found

Can still boot into the generation I'm doing the upgrade on, and the file does indeed exist in /boot/EFI/nixos, but I guess systemd-boot cannot find it.

edit: Tried updating to 16.09 from unstable, same issue. Went back to an even older generation (16.09) and the problem still persisted. At the moment, it is impossible to change current configuration and have the ability to boot into it.

### Steps to reproduce

- Change some configuration
- Do a rebuild switch/boot --upgrade
- Reboot
- Attempt to launch newest generation from systemd-boot
- Error

That's pretty much all there is to go on, don't know what caused it or how to fix it.

## Technical details

* System: `17.03beta194.5b0c9d4 (Gorilla)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "17.03beta194.5b0c9d4"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23467
