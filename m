From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 18.03 NFS test fails on Hydra
Date: Thu, 19 Jul 2018 07:55:34 +0000
Message-ID: <43800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43800
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://hydra.nixos.org/build/77644569
https://hydra.nixos.org/build/77644107

eg.
```
client1# checking /dev/vda...
client1# fsck (busybox 1.28.1)
client1# [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
client1# /dev/vda: recovering journal
client1# /dev/vda contains a file system with errors, check forced.
client1# /dev/vda: 215/32768 files (0.9% non-contiguous), 10159/131072 blocks
client1# [    1.173538] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
client1# [    1.173538]
client1# [    1.175115] CPU: 0 PID: 1 Comm: init Not tainted 4.14.55 #1-NixOS
client1# [    1.176164] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.11.0-0-g63451fca13-prebuilt.qemu-project.org 04/01/2014
client1# [    1.178028] Call Trace:
client1# [    1.178477]  dump_stack+0x5c/0x85
client1# [    1.179050]  panic+0xd5/0x232
client1# [    1.179551]  do_exit+0xad0/0xad0
client1# [    1.180125]  ? handle_mm_fault+0xaa/0x1e0
client1# [    1.180806]  do_group_exit+0x3a/0xa0
client1# [    1.181394]  SyS_exit_group+0x10/0x10
client1# [    1.182023]  do_syscall_64+0x67/0x120
client1# [    1.182768]  entry_SYSCALL_64_after_hwframe+0x3d/0xa2
client1# [    1.183567] RIP: 0033:0x7f01863ca0e8
client1# [    1.184168] RSP: 002b:00007ffe6e7f43d8 EFLAGS: 00000202 ORIG_RAX: 00000000000000e7
client1# [    1.185356] RAX: ffffffffffffffda RBX: 00000000014ac7a0 RCX: 00007f01863ca0e8
client1# [    1.186480] RDX: 0000000000000001 RSI: 000000000000003c RDI: 0000000000000001
client1# [    1.187603] RBP: 0000000000000004 R08: 00000000000000e7 R09: ffffffffffffff80
client1# [    1.188749] R10: 0000000000000000 R11: 0000000000000202 R12: 00007ffe6e7f4788
client1# [    1.189867] R13: 00007ffe6e7f4780 R14: 0000000000000000 R15: 0000000000000000
client1# [    1.191131] Kernel Offset: 0x1c000000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
client1# [    1.192856] Rebooting in 1 seconds..
```


### Steps to reproduce
nix-build nixos/tests/nfs.nix

The weird thing is that this appears to happen on nixos-18.03, not just release-18.03. Perhaps kernel modules on the test host are playing a role here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43800
