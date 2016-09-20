From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nixos-rebuild build-vm-with-bootloader" fails
Date: Tue, 20 Sep 2016 11:05:43 +0000
Message-ID: <18783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18783
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'build-vm-with-bootloader' fails. 'build-vm' works.
### Steps to reproduce

```
$ nixos-rebuild -I nixpkgs=. -I nixos-config=configuration.nix build-vm-with-bootloader
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/zzbjpxcfxrnzihkkdqghdm3ywfrwzg9b-nixos-boot-disk.drv
  /nix/store/6gxp4bflsaqavb493p9wg8wsjl6clqxl-run-nixos-vm.drv
  /nix/store/488cakp8gq6p59289bn4a3ilsxq73y1z-nixos-vm.drv
building path(s) ‘/nix/store/x98r4wi5iyvh4aaxl49d6kxw5nmqsc4z-nixos-boot-disk’
Formatting '/nix/store/x98r4wi5iyvh4aaxl49d6kxw5nmqsc4z-nixos-boot-disk/disk.img', fmt=qcow2 size=41943040 encryption=off cluster_size=65536 lazy_refcounts=off refcount_bits=16
QEMU 2.6.1 monitor - type 'help' for more information
(qemu) char device redirected to /dev/pts/0 (label serial0)
builder for ‘/nix/store/zzbjpxcfxrnzihkkdqghdm3ywfrwzg9b-nixos-boot-disk.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/6gxp4bflsaqavb493p9wg8wsjl6clqxl-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/488cakp8gq6p59289bn4a3ilsxq73y1z-nixos-vm.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/488cakp8gq6p59289bn4a3ilsxq73y1z-nixos-vm.drv’ failed

```

configuration.nix:

```
{ config, lib, pkgs, ... }:

{ # empty config
}
```

At first I thought it was just poor error handling due to missing boot.loader config or something. But the same error happens when I using my regular/working configuration.nix file.
## Technical details
- System: NixOS 16.09
- Nix version: 1.11.4
- Nixpkgs version: 62606be9b07e11b59fad35113a9a22627fc15e1b (master branch as of today), also tested on NixOS 16.03/16.09/unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18783
