From: "dryya" <dryya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: Incorrect file system settings when using btrfs subvolumes
Date: Sun, 12 Feb 2023 17:56:15 +0000
Message-ID: <53177.c1427093075@nixpkgs.nixlore.dev>
In-Reply-To: <53177@nixpkgs.nixlore.dev>
References: <53177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53177#issuecomment-1427093075
X-GitHub-Login: dryya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't experience the second issue when running `nixos-generate-config --root /mnt` with BTRFS subvolumes  from a NixOS 22.11 live USB. For each subvolume, `options` was set to `[ "subvol=@" ]`, `[ "subvol=@home" ]`, etc.

I did notice that since I was using a LUKS volume, `device` was set to `"/dev/mapper/name"`. The configuration worked fine. However, when I ran `nixos-generate-config` again directly from the installed system, `device` pointed to the UUID of the partition (within the LUKS volume). This also works fine and doesn't create any errors, but this inconsistency could be related to the first issue in the original report.

However, in general I was unable to reproduce any errors or failures.

Generated from Live USB:
```
  boot.initrd.luks.devices."nixos".device = "/dev/disk/by-uuid/<my-uuid>";

  fileSystems."/" =
    { device = "/dev/mapper/nixos";
      fsType = "btrfs";
      options = [ "subvol=@" ];
    };

  fileSystems."/home" =
    { device = "/dev/mapper/nixos";
      fsType = "btrfs";
      options = [ "subvol=@home" ];
    };
```
Generated from running system:
```
  boot.initrd.luks.devices."nixos".device = "/dev/disk/by-uuid/<myuuid>";

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/<different-uuid>";
      fsType = "btrfs";
      options = [ "subvol=@" ];
    };

  fileSystems."/home" =
    { device = "/dev/disk/by-uuid/<different-uuid>";
      fsType = "btrfs";
      options = [ "subvol=@home" ];
    };
```
Findmnt output (/dev and such omitted):
```
TARGET                        SOURCE                         FSTYPE     OPTIONS
/                             /dev/mapper/nixos[/@]          btrfs      rw,ssd,space_cache=v2,subvolid=<num>,subvol=/@
├─/boot                       /dev/nvme0n1p1                 vfat       rw,relatime,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro
├─/home                       /dev/mapper/nixos[/@home]      btrfs      rw,ssd,space_cache=v2,subvolid=<num>,subvol=/@home
```
