From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create bootable config with systemd-boot and ZFS
Date: Fri, 31 Mar 2017 02:18:59 +0000
Message-ID: <24495.c290597261@nixpkgs.nixlore.dev>
In-Reply-To: <24495@nixpkgs.nixlore.dev>
References: <24495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24495#issuecomment-290597261
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep.

Made with gdisk ef00

```
  fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/6E67-E683";
        fsType = "vfat";
      };
```

---

Maybe my config is wrong? I've set:

```
  boot.loader = {
    grub.enable = false;
    systemd-boot.enable = true;
    gummiboot.enable = true;
    efi.canTouchEfiVariables = true;
  };
  # Bootloader settings
  boot.zfs.forceImportAll = "false";
  boot.zfs.forceImportRoot = "false";
  boot.initrd.supportedFilesystems = [ "zfs" ];
  boot.supportedFilesystems = [ "zfs" ];
  boot.loader.efi.efiSysMountPoint = "/boot";
```
