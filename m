From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs: not working with hardened kernel 4.20
Date: Sun, 06 Jan 2019 20:54:09 +0000
Message-ID: <53522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53522
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With boot virtual pc output error
`spl: version magic '4.20.0 SMP mod_unload modversions RANDSTRUCT_PLUGIN`

Channel nixos-unstable-small
### Steps to reproduce
My configuration
```
# hardware-configuration.nix
  imports = [
    <nixpkgs/nixos/modules/profiles/qemu-guest.nix>
    <nixpkgs/nixos/modules/profiles/hardened.nix>
  ];
 
  boot.initrd.availableKernelModules = [ "ata_piix" "uhci_hcd" "ehci_pci" "sr_mod" ];
  boot.kernelModules = [ ];
  boot.extraModulePackages = [ ];
 
# configuration.nix
  boot.kernelPackages = pkgs.linuxPackages_latest_hardened;
 
# zfs.nix
  boot = {
    loader.grub.zfsSupport = true;
    supportedFilesystems = [ "zfs" ];
    zfs.forceImportRoot = true;
    zfs.forceImportAll = true;
    zfs.enableUnstable = true;
    zfs.devNodes = "/dev/disk/by-path";
  };
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0, NixOS, 19.03.git.a9689de (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixos-19.03pre165530.be1c03ddaf8, nixos-18.09-18.09.1834.9d608a6f592"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53522
