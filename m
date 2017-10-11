From: "unixbhaskar" <unixbhaskar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to switch to latest kernel and importantly boot with it
Date: Wed, 11 Oct 2017 23:34:13 +0000
Message-ID: <30335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30335
X-GitHub-Login: unixbhaskar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
How to switch to the latest kernel and importantly to boot with it.
`
[root@NixOS:/etc]# nix-env -q linux
linux-4.14-rc2

[root@NixOS:/etc]# uname -a
Linux NixOS 4.9.53 #1-NixOS SMP Thu Oct 5 07:44:17 UTC 2017 x86_64 GNU/Linux

[root@NixOS:/etc]# nix-env --set-flag active false linux
setting flag on ‘linux-4.14-rc2’
building path(s) ‘/nix/store/y64h68zqy7dv08cqpnd91lrnyr49d0z3-user-environment’
created 900 symlinks in user environment

and it's still showing :

[root@NixOS:/boot/loader/entries]# cat NixOs.conf
title NixOS
version 17.09.1535.1fdca25ee8,
linux /EFI/nixos/56lz3l0n4ibqn2d6i9jv4jzrr9kqhjli-linux-4.9.53-bzImage.efi
initrd /EFI/nixos/zalgxl8i8fc2zjkmkzsyp826fxdnciay-initrd-initrd.efi
options systemConfig=/nix/store/2wdficchly7gdrxjr65nggf4d34sw8ar-nixos-system-NixOS-17.09.1535.1fdca25ee8 init=/nix/store/2wdficchly7gdrxjr65nggf4d34sw8ar-nixos-system-NixOS-17.09.1535.1fdca25ee8/init loglevel=4
machine-id 6ea528b0808c4ec6853d7a346c075bd7
`

### Steps to reproduce

Look like there is no straight forward way of upgrading to a latest kernel or documented in your manual.

Could provide me the steps.So I can record it for future references

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30335
