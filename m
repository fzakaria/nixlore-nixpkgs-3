From: "dasjoe" <dasjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix ZFS root mount
Date: Fri, 18 Sep 2015 21:42:54 +0000
Message-ID: <9905.c141575854@nixpkgs.nixlore.dev>
In-Reply-To: <9905@nixpkgs.nixlore.dev>
References: <9905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9905#issuecomment-141575854
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't set `mountpoint=legacy`, this is how I create rpools:

``` bash
HOST=interzone
DISKS="/dev/disk/by-id/ata-SAMSUNG_SSD_830_Series_S0WKNYAC302936"

zpool create \
  -f \
  -o ashift=13 \
  -O normalization=formD \
  -O atime=off \
  -O canmount=off \
  -O compression=lz4 \
  -O mountpoint=/ \
  -R /mnt \
  "$HOST"-rpool \
  "$DISKS"

for disk in $DISKS; do
  parted -s "$disk" mkpart GRUB2 48s 2047s
  parted -s $disk set 2 bios_grub on
done

zfs set sync=disabled "$HOST"-rpool
zfs create -o canmount=off -o mountpoint=none "$HOST"-rpool/ROOT
zfs create -o canmount=noauto -o mountpoint=/ "$HOST"-rpool/ROOT/15.09
zfs mount "$HOST"-rpool/ROOT/15.09
zpool set bootfs="$HOST"-rpool/ROOT/15.09 "$HOST"-rpool
```
