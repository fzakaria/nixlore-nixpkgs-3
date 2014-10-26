From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sun, 26 Oct 2014 20:37:09 +0000
Message-ID: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the bootloader for iso generation from Grub to syslinux. In addition this adds USB booting support, so that "dd" can be used to burn the generated ISO to USB thumbdrives
instead of needing applications like UnetBootin.

Most of this is based on the ISO generation methods that is used for ArchLinux.

---

Prebuilt iso by @lethalman, updated 26 Feb 2015, based on unstable release of 25 Feb 2015 (commit a869c83):
- Graphical ISO x86_64-linux: http://lethal.noip.me/dl/nixos-graphical-15.05pre56789.gfedcba-x86_64-linux.iso (sha256: 646cc4e699613cae436cab7c22207603ef0c0995a985b6d76507e79137c4ad0a)
- Minimal ISO x86_64-linux: http://lethal.noip.me/dl/nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso (sha256: 97b15d201c37a8c7a19a6b60e5d24bc82dcd83edb42dabfc7a78ed23bdd3517b)

---

Shared doc for tests: https://docs.google.com/spreadsheets/d/103doEIjC_Sk_nkmSq9stkVD3tbh4st_4JKYLlXAel84/edit#gid=1631478778

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4678
base-commit: 75a988394b35b8f95f19bbd31384f40977a991f8
