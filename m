From: "fruser" <fruser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keep LVM Cache configuration persistent between reboots
Date: Wed, 14 Feb 2018 04:36:42 +0000
Message-ID: <34951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34951
X-GitHub-Login: fruser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Possible duplicate to [issue-15516](https://github.com/NixOS/nixpkgs/issues/15516)
Every time I restart my machine, I loose LVM cache configuration and mapped device.

If I try to re-enable volume group manually, I get the following error message:
```sh
Check of pool MAINDATAVG/maindata_cachepool failed (status:1). Manual repair required!
  0 logical volume(s) in volume group "MAINDATAVG" now active
```


### Steps to reproduce
1. Configure lvm cache as:
```sh
lvcreate --type cache --cachemode writethrough -L 20G -n dataLV_cachepool dataVG/dataLV /dev/sdx
```
2. Verify that /dev/mapper folder lists newly created cached lv
3. Reboot the machine


## Technical details
This is my boot section of the `configuration.nix` file:
```nix
boot = {
    # Use the systemd-boot EFI boot loader.
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    initrd = {
      availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" "crc32c_intel" ];
      kernelModules = [ "dm-cache" "dm-cache-smq" ];
    };
    cleanTmpDir = true;
    tmpOnTmpfs = true;
    kernelModules = [ "kvm-intel" ];
    extraModulePackages = [ ];
    kernelPackages = pkgs.linuxPackages_latest;
  };
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results:
```sh
- system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 17.09.3001.395fe7f8bcb (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3001.395fe7f8bcb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34951
