From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: add RockPro64 support, fix Rock64 build, misc related changes
Date: Fri, 18 Jan 2019 17:36:23 +0000
Message-ID: <53170.c455627521@nixpkgs.nixlore.dev>
In-Reply-To: <53170@nixpkgs.nixlore.dev>
References: <53170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53170#issuecomment-455627521
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I just `dd` it to the card manually. `idbloader.img` needs to be placed at sector 64. I usually add a partition that starts at sector 64 to make updating less error prone, but this is not necessary.

My disk layout looks like this:
```
Disk /dev/mmcblk1: 29.1 GiB, 31268536320 bytes, 61071360 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: gpt
Disk identifier: 8BCF5A28-7359-4B24-922B-4593E27C33FE

Device         Start      End  Sectors  Size Type
/dev/mmcblk1p1    64     8063     8000  3.9M Linux filesystem
/dev/mmcblk1p2 16384 61071326 61054943 29.1G Linux filesystem
```
This allows me to run `dd if=/path/to/idbloader.img of=/dev/mmcblk1p1` to update the bootloader.
