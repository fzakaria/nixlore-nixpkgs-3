From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gparted reports incorrect partition schemes when zfs is present
Date: Wed, 03 Jun 2020 02:52:02 +0000
Message-ID: <24912.c637921490@nixpkgs.nixlore.dev>
In-Reply-To: <24912@nixpkgs.nixlore.dev>
References: <24912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24912#issuecomment-637921490
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gparted-1.1.0` now shows all 4 partitions on my disk, with correct sizes.  Output today from `blkid` is also much more reasonable:

```
02:45:50 164 prandtl 0 $ sudo blkid /dev/sda
/dev/sda: PTUUID="242cda8d-e2db-11e7-8765-507b9d44a347" PTTYPE="gpt"
02:45:59 165 prandtl 0 $ blkid /dev/sda1
/dev/sda1: UUID="7A1C-4850" BLOCK_SIZE="512" TYPE="vfat" PARTLABEL="efi" PARTUUID="3110f1b1-67cc-482f-9d73-963e6ba54f71"
02:46:13 166 prandtl 0 $ blkid /dev/sda2
/dev/sda2: UUID="8006dab3-3e3c-4ceb-b325-b8ed98d72f66" TYPE="swap" PARTUUID="dbe588cd-afe6-3242-b899-f3e2e1998de4"
02:46:15 167 prandtl 0 $ blkid /dev/sda3
/dev/sda3: LABEL="zpool" UUID="7391117795939420635" UUID_SUB="17114677486215839739" BLOCK_SIZE="4096" TYPE="zfs_member" PARTLABEL="zpool" PARTUUID="c3f64887-a7fe-43b3-bb7f-3a5ea2637fde"
02:46:16 168 prandtl 0 $ blkid --version
blkid from util-linux 2.35.1  (libblkid 2.35.1, 31-Jan-2020)```
