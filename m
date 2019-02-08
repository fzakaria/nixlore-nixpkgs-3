From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel-4.19 on current nixpkgs-channels/nixos-18.09-small does not build due to no longer necessary patch
Date: Fri, 08 Feb 2019 10:38:12 +0000
Message-ID: <55441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55441
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
on https://github.com/NixOS/nixpkgs-channels/tree/nixos-18.09-small (@ 8c492fee0054a8613ce91ebf832ceec66288597d)does the linux kernel 4.19 not build with the following log:
```
[...]

stripping FHS paths in `./init/Makefile'...
applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch
patching file net/bridge/br_private.h
Hunk #1 succeeded at 48 (offset 9 lines).
applying patch /nix/store/h4c3bag6lv3y47sbx83339xnalmlmdmg-modinst-arg-list-too-long.patch
patching file scripts/Makefile.modinst
Hunk #1 succeeded at 10 (offset 1 line).
applying patch /nix/store/a50sdgjp042wsk7i2av62zynwpyn78nz-raspberry-pi-wifi-fix.patch
patching file drivers/mmc/host/sdhci-iproc.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file drivers/mmc/host/sdhci-iproc.c.rej
note: keeping build directory '/tmp/nix-build-linux-config-4.19.20.drv-6'
builder for '/nix/store/f2n3x91h9m1cmqmnjkgwmj035rp4m3i1-linux-config-4.19.20.drv' failed with exit code 1
cannot build derivation '/nix/store/v2d8c37gh7lyaab3l856y6y9rsq0s7rq-linux-4.19.20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/39srva1vig5dxmv826l1fm2ky21snjla-nixos-system-T470p-18.09pre-git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/39srva1vig5dxmv826l1fm2ky21snjla-nixos-system-T470p-18.09pre-git.drv' failed
```

### The Problem:
The patch `kernelPatches.raspberry_pi_wifi_fix` is still aplied:
https://github.com/NixOS/nixpkgs-channels/blob/8c492fee0054a8613ce91ebf832ceec66288597d/pkgs/top-level/all-packages.nix#L14121-L14130
although the kernel is at version 4.19.20, which already contains the patch:
https://github.com/NixOS/nixpkgs-channels/blob/8c492fee0054a8613ce91ebf832ceec66288597d/pkgs/os-specific/linux/kernel/linux-4.19.nix#L6


### Steps to reproduce

Just call `nixos-rebuild` with the state above.


# How to fix:
This can be fixed by applying  09af2fb9e0d948dcf71d2008bd8426fa3ee8f25f

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.19, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - channels(mhuber): `""`
 - nixpkgs: `$HOME/myconfig/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55441
