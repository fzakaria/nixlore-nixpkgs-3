From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 instance bricked after nixos-rebuild switch --upgrade (unstable channel)
Date: Fri, 11 Mar 2016 16:45:24 +0000
Message-ID: <13839.c195446353@nixpkgs.nixlore.dev>
In-Reply-To: <13839@nixpkgs.nixlore.dev>
References: <13839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13839#issuecomment-195446353
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having fs options being a string _should_ not brick your installation but it looks like it did. Currently it splits a string into an array have a look at:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems.nix#L51

Please post your current `filesystems` and `initrd` config. If possible boot the system with a higher `loglevel` kernel argument.

the best way to debug this might be to look into your initrd init file. I have written up how to find it below. [Here's](https://github.com/NixOS/nixpkgs/blob/142f65e07a7f3c8d37eb150443140213d80a7046/nixos/modules/system/boot/stage-1-init.sh) how the init script is generated. The error happens between these two lines:
```
starting device mapper and LVM...
NOCHANGE: partition 1 is size 41940992. it cannot be grown
checking /dev/disk/by-label/nixos...
```
After the first message `lvm vgchange -ay` is executed. I don't think that this is the source of fail because it still is able to produce the second message.

Afterwards `initrd.postDeviceCommands` is executed. If you don't have any `postDeviceCommands` the problem is likely to be in your `fsinfo` file. Skip down to
```
mkdir -p $targetRoot
```
in your initrd init script. The fsinfo file is loaded here via `exec 3< ${pathToYourFsinfoFile}` and parsed afterwards within the loop. Please post the content of this file. This file contains all filesystem options and mount points. If there is a problem with `filesystems.*.options` you will find it here.

The file consists of one or more mount entries each consisting of exactly 4 lines:
1. mount point
2. device
3. ext4
4. mount options

If your mount options are screwed up this is where you'll find it.

---

To find your init script look at your bootloader config to locate the initrd file, then:
```
cp ${initrd} x.gz
gunzip x.gz
cat x | cpio --extract
ls -l init # points to your init script within initrds /nix/store
```
