From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aarch64: Upgrading fails with "The bootloader cannot find the proper kernel image."
Date: Mon, 29 Oct 2018 14:14:56 +0000
Message-ID: <49399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49399
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Upgrading a RPi3 with `nixos-rebuild -Q boot --upgrade` results in the following error:
```
builder for '/nix/store/vwf0da70yvd9wi1j29ggc12rjj5afv6c-nixos-system-gw-19.03pre157274.0b381dd9ca5.drv' failed with exit code 1; last 2 log lines:
  The bootloader cannot find the proper kernel image.
  (Expecting /nix/store/55l7999chwi8n44ybp3g6jr15gvp16xz-linux-4.19/Image)
error: build of '/nix/store/vwf0da70yvd9wi1j29ggc12rjj5afv6c-nixos-system-gw-19.03pre157274.0b381dd9ca5.drv' failed

[root@gw:~]$ ls /nix/store/55l7999chwi8n44ybp3g6jr15gvp16xz-linux-4.19/
dtbs  lib

[root@gw:~]$ 
```
From the above it's clear that `Image` is not available.

### Steps to reproduce
On a RPi3 execute `nixos-rebuild -Q boot --upgrade`

## Technical details
 - system: `"aarch64-linux"`
 - host os: `Linux 4.18.16, NixOS, 19.03pre156243.9772ea03140 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre157274.0b381dd9ca5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49399
