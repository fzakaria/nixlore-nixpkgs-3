From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs is broken on kernel 4.16
Date: Fri, 20 Apr 2018 11:20:36 +0000
Message-ID: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I switch to Kernel 4.16, there appear many debug messages on the screen regarding detection of USB devices while I am asked for the passphrase to decrypt the filesystem.
After I enter the passphrase, the import of the ZFS pool fails. It just keeps adding dots while trying to import.
This error does not occur on Kernel 4.15.16.
It is already strange, that there are debug messages appearing thile the prompt for the inpurt is open. This is not the case on Kernel 4.15.16.

### Steps to reproduce

- Switch kernel from 4.15.16 to 4.16
- Reboot
- Try do decrypt the volume while debug messages are printed on the console
- ZFS fails to import


## Technical details

### NixOS details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.16, NixOS, 18.09pre135256.6c064e6b1f3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
 - nix-channel: `https://nixos.org/channels/nixos-unstable`

### Device details
 - device: `20J6S0DM00 ThinkPad T470p`
 - cpu: `Intel(R) Core(TM) i7-7700HQ CPU @ 2.80GHz`
 - gpu: `Intel Corporation Device 591b (rev 04)`

### ZFS Config
```nix
# /etc/nixos/hardware-configuration.nix
  boot.initrd.luks.devices = [ 
    {   
      name = "znixos";
      device = "/dev/disk/by-partlabel/cryptroot";
      allowDiscards = true;
      preLVM = true;
    }   
  ];  
  fileSystems."/" =
    { device = "znixos/root/nixos";
      fsType = "zfs";
    };  
```
```nix
# /etc/nixos/configuration.nix
  boot.zfs.forceImportRoot = false;
  boot.zfs.forceImportAll = false;
  boot.supportedFilesystems = [ "zfs" ];

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39225
