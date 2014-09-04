From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub 2 regression: nixos-rebuild switch fails to install grub (with zfs) on lvm device/s
Date: Thu, 04 Sep 2014 14:49:18 +0000
Message-ID: <3966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3966
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington

Recent grub commits (starting at 469f22d717e53c48d13a66ca862942e8098accc5 or 36614ff3e290a9330dd8e29bdc6cc38ede1e7001) have introduced a regression where Grub fails to find the device to install itself onto. This happens when "nixos-rebuild switch" tries to update grub 2 with zfs support, when using lvm for /boot, I suspect that it's not an lvm specific issue, although I didn't test this. I'll debug further when I can, here is a dump of some configuration for reproduction purposes.

Error message:

```
/nix/store/yx8l18jvs18n5afgsf38dn9gzhqcxf5l-grub-zfs-2.02-git-1de3a4/sbin/grub-install: error: cannot find a GRUB drive for /root/nixpkgs/ata-Samsung_SSD_840_PRO_Series_SERIALID1.  Check your device.map.
```

Example boot settings.

```
  # Use the GRUB 2 boot loader.
  boot.loader.grub = {
     enable = true;
     version = 2;
     devices = [
      # /boot is mirrored using lvm across the first partitions of the two ssd's
      "ata-Samsung_SSD_840_PRO_Series_SERIALID1"
      "ata-Samsung_SSD_840_PRO_Series_SERIALID2"
    ];
  };

  # zfs support
  boot.supportedFilesystems = [ "zfs" ];

  # early device mapper support for lvm /boot mount
  boot.initrd.kernelModules = [ "dm_mirror" ];
```

Example /boot mount point.

```
  fileSystems."/boot" =
    { device = "/dev/mapper/boot-lvol0";
      fsType = "ext2";
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3966
