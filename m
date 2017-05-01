From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Booting with zfs root filesystem may spuriously fail
Date: Mon, 01 May 2017 12:10:29 +0000
Message-ID: <25383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25383
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Booting during stage 1 results in
```
running udev...
starting device mapper and LVM...
importing root ZFS pool "rpool"...
mounting rpool/root/nixos on /...
mount: mounting rpool/root/nixos on /mnt-root/ failed: Device or resource busy
```
This failure is spurious in that it only happens once every a few boots and does not seem to depend on whether the system was shut down cleanly beforehand or stuff like this.

I strongly suspect the problem is caused by device mapper/LVM but I can’t find how to disable them.

### Steps to reproduce

Here’re my ZFS datasets and ZVOLs:
```
$ zfs list
NAME                     USED  AVAIL  REFER  MOUNTPOINT
rpool                   28.5G   219G    96K  /rpool
rpool/home              8.45G   219G  8.45G  legacy
rpool/root              13.8G   219G    96K  none
rpool/root/nixos        13.8G   219G  13.8G  legacy
rpool/vm                6.24G   219G    96K  /rpool/vm
rpool/vm/mips-debian    1.36G   219G  1.36G  - <- zvol
rpool/vm/mipsel-fedora  2.17G   219G  2.17G  - <- zvol
rpool/vm/ppc64-fedora   2.71G   219G  2.71G  - <- zvol
```
And the relevant nix configuration:
```
  boot.kernelModules = [ ... "zfs" ];

  services.udev.extraRules = ''
    ENV{ID_FS_TYPE}=="zfs", ATTR{queue/scheduler}="noop"
    ENV{ID_FS_TYPE}=="zfs_member", ATTR{queue/scheduler}="noop"
    SYMLINK=="zvol/rpool/vm/*", GROUP="vm", MODE="0660"
  '';

  fileSystems."/" =
    { device = "rpool/root/nixos";
      fsType = "zfs";
    };

  fileSystems."/home" =
    { device = "rpool/home";
      fsType = "zfs";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/E3E2-E34C";
      fsType = "vfat";
    };

  fileSystems."/tmp" =
    { device = "tmpfs";
      fsType = "tmpfs";
    };
```
## Technical details

* System: 17.09pre106230.e89343dc08 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* boot.kernelPackages = pkgs.linuxPackages_4_10;
* boot.zfs.enableUnstable = true; # needed to be able to use 4.10.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25383
