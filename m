From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gparted reports incorrect partition schemes when zfs is present
Date: Mon, 26 Aug 2019 15:29:50 +0000
Message-ID: <24912.c524907216@nixpkgs.nixlore.dev>
In-Reply-To: <24912@nixpkgs.nixlore.dev>
References: <24912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24912#issuecomment-524907216
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Ticket on gparted](https://gitlab.gnome.org/GNOME/gparted/issues/14) says this is an issue with `blkid`. 

I confirm that on my computer, `blkid` reports correct labels & types for /dev/sda1 .. /dev/sda3, but for /dev/sda (whole disk) it has a surprising mix of GPT & zpool.  Probably /dev/sda & /dev/sda3 shouldn't have the same UUID.

I haven't found a fix or workaround yet; will post if I learn more.

```
15:14:52 21 prandtl 0 $ blkid /dev/sda
/dev/sda: LABEL="zpool" UUID="7391117795939420635" UUID_SUB="17114677486215839739" TYPE="zfs_member" PTUUID="242cda8d-e2db-11e7-8765-507b9d44a347" PTTYPE="gpt"
15:15:36 22 prandtl 0 $ blkid /dev/sda1
/dev/sda1: UUID="7A1C-4850" TYPE="vfat" PARTLABEL="efi" PARTUUID="3110f1b1-67cc-482f-9d73-963e6ba54f71"
15:15:38 23 prandtl 0 $ blkid /dev/sda2
/dev/sda2: UUID="adAxDg-80yI-8yYi-ls3P-f4CX-prc6-jWKSc0" TYPE="LVM2_member" PARTLABEL="lvm" PARTUUID="8703bdfd-ed54-4712-859a-a620aba4ffd9"
15:15:39 24 prandtl 0 $ blkid /dev/sda3
/dev/sda3: LABEL="zpool" UUID="7391117795939420635" UUID_SUB="17114677486215839739" TYPE="zfs_member" PARTLABEL="zpool" PARTUUID="c3f64887-a7fe-43b3-bb7f-3a5ea2637fde"
```
