From: "lenzj" <lenzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CPU microcode is not always prepended first in the initrd file
Date: Sat, 11 Feb 2017 17:17:01 +0000
Message-ID: <22674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22674
X-GitHub-Login: lenzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When enabling "hardware.cpu.intel.updateMicrocode = true;", the intel-ucode.img file is not always prepended first in the initrd file.  If the "intel-ucode.img" file is not prepended first the system will crash at boot.

### Steps to reproduce
Use the following two settings in the "configuration-hardware.nix" file (order doesn't matter):
boot.initrd.prepend = [ "/boot/crypto_keyfile.cpio.gz" ];
hardware.cpu.intel.updateMicrocode = true;

The order can be confirmed using the following command at the prompt:
nixos-option boot.initrd.prepend

### Workaround
Place the following setting in the main "configuration.nix" file instead:
boot.initrd.prepend = [ "/boot/crypto_keyfile.cpio.gz" ];

## Technical details
* System: (NixOS: 16.09.1650.d2cd8a0 (Flounder))
* Nix version: (nix-env (Nix) 1.11.6)
* Nixpkgs version: ("16.09.1650.d2cd8a0")
#

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22674
