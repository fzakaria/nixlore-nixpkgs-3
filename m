From: "wirthan" <wirthan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot mount xfs root partition with kernel 4.19 or later
Date: Sat, 13 Apr 2019 07:01:09 +0000
Message-ID: <59384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59384
X-GitHub-Login: wirthan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading from 18.09 to 19.03 my system fails to mount the root partition (xfs).

It runs fsck, and later fails with:
> mount: mounting /dev/disk/by-uuid/??? on /mnt-root/ failed: Invalid argument
> An error occured in stage 1 of the boot process ...

### Steps to reproduce

nix-channel --add https://nixos.org/channels/nixos-19.03 nixos
nix-channel --update
nixos-rebuild switch

## Technical details

**hardware-configuration.nix:**
```
boot.kernelModules = [ "kvm-intel" "xfs" ];
fileSystems."/" =
  { device = "/dev/disk/by-uuid/32efabe2-911b-4da9-a9e1-13ec93dc1b4d";
    fsType = "xfs";
    options = ["defaults" "discard" "noatime" "nobarrier"];
  };
```
**/nix/store/rlfna41bld4wlbxvg3yjackkl3nssl7w-etc-fstab:**
```
/dev/disk/by-uuid/32efabe2-911b-4da9-a9e1-13ec93dc1b4d / xfs defaults,discard,noatime,nobarrier 0 1
/dev/disk/by-uuid/D9A3-1F95 /boot vfat defaults 0 2
/dev/disk/by-uuid/b7490d95-2dc0-4b5b-b1ae-b5d0690467b0 /home xfs defaults,discard,noatime,nobarrier 0 2
/dev/disk/by-uuid/1028883d-0360-4779-a5ea-ee2950d6f415 /var/lib/containers xfs defaults,discard,noatime,nobarrier 0 2
/dev/disk/by-label/swap none swap
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59384
