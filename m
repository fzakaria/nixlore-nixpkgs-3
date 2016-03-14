From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 EBS instances use ephemeral disks for /nix unionfs
Date: Mon, 14 Mar 2016 12:01:01 +0000
Message-ID: <12613.c196278585@nixpkgs.nixlore.dev>
In-Reply-To: <12613@nixpkgs.nixlore.dev>
References: <12613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12613#issuecomment-196278585
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Am I correct, the fixes should go to 16.03-beta and 16.03-beta-small channels also? Currently 16.03-beta-small is unbootable on c3.large

EDIT: ah, it is already there. Though I still have error
```
[1;32m<<< NixOS Stage 1 >>>[0m

loading module xen-blkfront...
loading module xen-netfront...
loading module af_packet...
loading module fuse...
loading module dm_mod...
running udev...
starting version 217
starting device mapper and LVM...
NOCHANGE: partition 1 is size 41940992. it cannot be grown
checking /dev/disk/by-label/nixos...
fsck (busybox 1.23.2, )
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
nixos: clean, 65310/1310720 files, 408998/5242624 blocks
resizing /dev/disk/by-label/nixos...
resize2fs 1.42.13 (17-May-2015)
Please run 'e2fsck -f /dev/disk/by-label/nixos' first.

mounting /dev/disk/by-label/nixos on /...
mkdir: can't create directory '/mnt-root/etc': File exists
getting EC2 instance metadata...
udhcpc (v1.23.2) started
Sending discover...
Sending select for 10.0.0.39...
Lease of 10.0.0.39 obtained, lease time 3600
mounting /dev/xvdb on /disk0...
checking /dev/xvdb...
fsck (busybox 1.23.2, )
[fsck.ext3 (1) -- /mnt-root/disk0] fsck.ext3 -a /dev/xvdb
/dev/xvdb: clean, 106989/1001712 files, 672351/3999104 blocks
mounting /dev/xvdb on /disk0...
mounting /dev/xvdc on /disk1...
checking /dev/xvdc...
fsck (busybox 1.23.2, )
[fsck.ext3 (1) -- /mnt-root/disk1] fsck.ext3 -a /dev/xvdc
/dev/xvdc: clean, 11/1001712 files, 105440/3999104 blocks
mounting /dev/xvdc on /disk1...
switch_root: can't execute '/nix/store/kic9jaabjbxgn3zky1xk70jci2zs9yld-nixos-15.09.git.f6d1666/init': No such file or directory
[    0.962858] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[    0.962858] 
[    0.963639] CPU: 1 PID: 1 Comm: switch_root Not tainted 3.18.26 #1-NixOS
[    0.963639] Hardware name: Xen HVM domU, BIOS 4.2.amazon 12/07/2015
[    0.963639]  ffff8800e8d38000 ffff8800e9de3e28 ffffffff814bc251 ffffffff818541b8
[    0.963639]  ffffffff81713d68 ffff8800e9de3ea8 ffffffff814bb43e 0000000000000001
[    0.963639]  0000000000000010 ffff8800e9de3eb8 ffff8800e9de3e58 ffffffff8185dd80
[    0.963639] Call Trace:
[    0.963639]  [<ffffffff814bc251>] dump_stack+0x46/0x58
[    0.963639]  [<ffffffff814bb43e>] panic+0xc1/0x1eb
[    0.963639]  [<ffffffff8106a045>] do_exit+0xac5/0xad0
[    0.963639]  [<ffffffff811aed3c>] ? vfs_write+0x15c/0x1f0
[    0.963639]  [<ffffffff8106a0e5>] do_group_exit+0x45/0xb0
[    0.963639]  [<ffffffff8106a164>] SyS_exit_group+0x14/0x20
[    0.963639]  [<ffffffff814c1fc9>] system_call_fastpath+0x12/0x17
[    0.963639] Kernel Offset: 0x0 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffff9fffffff)
```
