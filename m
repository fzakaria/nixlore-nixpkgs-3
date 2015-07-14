From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfs_repair is missing from initrd
Date: Tue, 14 Jul 2015 20:52:42 +0000
Message-ID: <8820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8820
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a (possible) corrupted xfs partition mounted at /. Grub prints errors "not a correct xfs inode", but xfs_repair think the partition is ok. I'm not sure who is right.

I got a problem running xfs_repair on / partition. To run a xfs_repair I have to umount /. I booted a system with boot.debug1devices option. fsck.xfs is a simple script that tell user to run xfs_repair. The problem is there is no xfs_repair on initrd!

To run xfs_repair I had to mount root partition, copy xfs_repair and all its dependencies on initrd, umount root partition. It would be great if initrd contains xfs_repair out of the box. At least in cases when a computer has at least for one xfs partition.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8820
