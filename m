From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NFS tests are broken
Date: Fri, 13 Jul 2018 10:27:47 +0000
Message-ID: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a recent regression of both [unstable](https://hydra.nixos.org/job/nixos/unstable-small/nixos.tests.nfs3.x86_64-linux) and [18.03](https://hydra.nixos.org/job/nixos/release-18.03-small/nixos.tests.nfs3.x86_64-linux).

Apparently it's not 100% reproducible: on a local machine, I was able to make [it](https://hydra.nixos.org/build/77361747) succeed once (but it failed two other times there).  Still, the 4.14.55 kernel bump seems to be the trigger, as I'm unable to reproduce the problem after reverting to 4.14.44 (3 successes).

Error log: <pre>
client1# checking /dev/vda...
client1# fsck (busybox 1.28.4)
client1# [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
client1# [    1.349044] usb 1-1: New USB device found, idVendor=0627, idProduct=0001
client1# [    1.350105] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=5
client1# [    1.351037] usb 1-1: Product: QEMU USB Tablet
client1# [    1.351622] usb 1-1: Manufacturer: QEMU
client1# [    1.352255] usb 1-1: SerialNumber: 42
client1# /dev/vda: recovering journal
client1# /dev/vda contains a file system with errors, check forced.
client1# [    1.375927] hidraw: raw HID events driver (C) Jiri Kosina
client1# /dev/vda: 213/32768 files (0.9% non-contiguous), 10170/131072 blocks
client1# [    1.380052] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
client1# [    1.380052]
client1# [    1.381262] CPU: 0 PID: 1 Comm: init Not tainted 4.14.55 #1-NixOS
client1# [    1.382092] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.11.1-0-g0551a4be2c-pre
built.qemu-project.org 04/01/2014
client1# [    1.383664] Call Trace:
client1# [    1.384001]  dump_stack+0x5c/0x85
client1# [    1.384426]  panic+0xd5/0x232
client1# [    1.384822]  do_exit+0xad0/0xad0
client1# [    1.385358]  ? handle_mm_fault+0xaa/0x1e0
client1# [    1.385879]  do_group_exit+0x3a/0xa0
client1# [    1.386348]  SyS_exit_group+0x10/0x10
client1# [    1.386798]  do_syscall_64+0x67/0x120
client1# [    1.387251]  entry_SYSCALL_64_after_hwframe+0x3d/0xa2
client1# [    1.387887] RIP: 0033:0x7fa23463e676
client1# [    1.388351] RSP: 002b:00007ffd2581c1f8 EFLAGS: 00000202 ORIG_RAX: 00000000000000e7
client1# [    1.389203] RAX: ffffffffffffffda RBX: 0000000001d1b704 RCX: 00007fa23463e676
client1# [    1.390065] RDX: 0000000000000001 RSI: 000000000000003c RDI: 0000000000000001
client1# [    1.391058] RBP: 0000000000000001 R08: 00000000000000e7 R09: ffffffffffffff80
client1# [    1.391964] R10: 0000000000000000 R11: 0000000000000202 R12: 00007ffd2581c588
client1# [    1.392818] R13: 00007ffd2581c580 R14: 0000000000000000 R15: 0000000000000000
client1# [    1.393775] Kernel Offset: 0x2200000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
client1# [    1.395035] Rebooting in 1 seconds..
</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43473
