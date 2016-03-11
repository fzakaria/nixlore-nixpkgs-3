From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EC2 instance bricked after nixos-rebuild switch --upgrade (unstable channel)
Date: Fri, 11 Mar 2016 15:09:35 +0000
Message-ID: <13839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13839
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

I've used EC2 instance created from image nixos-14.12.323.9164307-x86_64-hvm
Just now I've typed in:
```
# nixos-rebuild switch --upgrade # this updated me to https://nixos.org/releases/nixos/unstable-small/nixos-16.09pre78374.8291ea6
  ... somewhere in the middle of rebuild log ...
  trace: warning: passing a comma-separated string for filesystem options is deprecated; use a list of strings instead. This will become a hard error in 16.09.
  ...
# nix-collect-garbage -d
# nix-store --gc --print-roots
/nix/var/nix/profiles/default-7-link -> /nix/store/y248csdv3n2r0zwwd9h27vqx0bx48gzp-user-environment
/nix/var/nix/profiles/per-user/root/channels-12-link -> /nix/store/w0kkap74l8nznc9wx4zwjb9pa7z0x99s-user-environment
/nix/var/nix/profiles/system-69-link -> /nix/store/fjmn1ahz269yjd04xdcb72dbqbwgag13-nixos-system-nixos-master-16.09pre78374.8291ea6
/run/booted-system -> /nix/store/b87x2f4ajwbm206zan6zx1g6qzg0r90m-nixos-system-nixos-master-16.03pre75763.bf605c1
/run/current-system -> /nix/store/fjmn1ahz269yjd04xdcb72dbqbwgag13-nixos-system-nixos-master-16.09pre78374.8291ea6
# reboot
```
I didn't notice that warning when upgrading (thanks for long console output history!), because upgrade log was enormous in size.
## Describe your issue here

The EC2 instance doesn't boot anymore
### Expected result
```
[1;32m<<< NixOS Stage 1 >>>[0m

loading module xen-blkfront...
loading module fuse...
loading module dm_mod...
running udev...
starting version 228
starting device mapper and LVM...
NOCHANGE: partition 1 is size 41940992. it cannot be grown
checking /dev/disk/by-label/nixos...
fsck (busybox 1.23.2, )
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
nixos: clean, 177402/1310720 files, 1490223/5242624 blocks
resizing /dev/disk/by-label/nixos...
resize2fs 1.42.13 (17-May-2015)
Please run 'e2fsck -f /dev/disk/by-label/nixos' first.

mounting /dev/disk/by-label/nixos on /...

[1;32m<<< NixOS Stage 2 >>>[0m

running activation script...
setting up /etc...
warning: not applying UID change of user ‘ntp’
starting systemd...
+ echo 'attempting to fetch configuration from user-data...'
attempting to fetch configuration from user-data...
+ export PATH=/nix/store/az01vawdln45ky3dc70ncfayj3c0dq2h-nix-1.10/bin:/nix/store/z3ajmsxpwac1f382r43ckl0haz45gnw5-wget-1.17.1/bin:/nix/store/lhf1z0xyghxpdyqb0mghbjbp7dla9kda-systemd-228/bin:/nix/store/dy92hq6ryvaj5bx5c6gi6fvnhyxdh78x-gnugrep-2.22/bin:/nix/store/a8md7hpm9drjmdhgla0l3pf7llwdkm31-gnused-4.2.2/bin:/nix/store/n8mrpmk51fz4sm7r61dqj3hkn8jz7lhz-nixos-rebuild/bin:/empty:/nix/store/9s9r019176g7cvn2nvcw41gsp862y6b4-coreutils-8.24/bin:/nix/store/hffcjhmsdyygp9826kbxl4wlw091zcpc-util-linux-2.27.1/bin:/nix/store/hffcjhmsdyygp9826kbxl4wlw091zcpc-util-linux-2.27.1/sbin:/nix/store/vvnp54d3cdpm6d77payl01c1z87rjcmn-openresolv-3.7.0/bin:/nix/store/vvnp54d3cdpm6d77payl01c1z87rjcmn-openresolv-3.7.0/sbin:/nix/store/xb9dmg2pl4g9847f9nrklcjkxqsyn9wl-readonly-mountpoint/bin
+ PATH=/nix/store/az01vawdln45ky3dc70ncfayj3c0dq2h-nix-1.10/bin:/nix/store/z3ajmsxpwac1f382r43ckl0haz45gnw5-wget-1.17.1/bin:/nix/store/lhf1z0xyghxpdyqb0mghbjbp7dla9kda-systemd-228/bin:/nix/store/dy92hq6ryvaj5bx5c6gi6fvnhyxdh78x-gnugrep-2.22/bin:/nix/store/a8md7hpm9drjmdhgla0l3pf7llwdkm31-gnused-4.2.2/bin:/nix/store/n8mrpmk51fz4sm7r61dqj3hkn8jz7lhz-nixos-rebuild/bin:/empty:/nix/store/9s9r019176g7cvn2nvcw41gsp862y6b4-coreutils-8.24/bin:/nix/store/hffcjhmsdyygp9826kbxl4wlw091zcpc-util-linux-2.27.1/bin:/nix/store/hffcjhmsdyygp9826kbxl4wlw091zcpc-util-linux-2.27.1/sbin:/nix/store/vvnp54d3cdpm6d77payl01c1z87rjcmn-openresolv-3.7.0/bin:/nix/store/vvnp54d3cdpm6d77payl01c1z87rjcmn-openresolv-3.7.0/sbin:/nix/store/xb9dmg2pl4g9847f9nrklcjkxqsyn9wl-readonly-mountpoint/bin
+ export NIX_PATH=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
+ NIX_PATH=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
++ mktemp
+ userData=/tmp/tmp.QPphmTqwoS
+ wget -q --wait=1 --tries=0 --retry-connrefused -O - http://169.254.169.254/2011-01-01/user-data

Welcome to [1mNixOS 16.03pre75763.bf605c1 (Emu)[0m!
```
### Actual result
```
loading module xen-blkfront...
loading module xen-netfront...
loading module fuse...
loading module dm_mod...
loading module af_packet...
running udev...
bringing up network interface eth0...
bringing up network interface lo...
acquiring IP address via DHCP...
udhcpc (v1.23.2) started
Sending discover...
Sending select for 10.0.0.37...
Lease of 10.0.0.37 obtained, lease time 3600
networking is up!
starting device mapper and LVM...
NOCHANGE: partition 1 is size 41940992. it cannot be grown
[    0.865319] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[    0.865319] 
[    0.866055] CPU: 0 PID: 1 Comm: init Not tainted 4.4.4 #1-NixOS
[    0.866055] Hardware name: Xen HVM domU, BIOS 4.2.amazon 12/07/2015
[    0.866055]  0000000000000000 ffff88007c887e20 ffffffff812b75af ffffffff817185f8
[    0.866055]  ffff88007c887eb0 ffff88007c887ea0 ffffffff8114b5de ffffffff00000010
[    0.866055]  ffff88007c887eb0 ffff88007c887e48 ffffffff81144961 0000000000000100
[    0.866055] Call Trace:
[    0.866055]  [<ffffffff812b75af>] dump_stack+0x63/0x84
[    0.866055]  [<ffffffff8114b5de>] panic+0xc6/0x203
[    0.866055]  [<ffffffff81144961>] ? perf_event_exit_task+0xc1/0x370
[    0.866055]  [<ffffffff8107287e>] do_exit+0xaae/0xaf0
[    0.866055]  [<ffffffff81072bbf>] ? SyS_wait4+0x6f/0xc0
[    0.866055]  [<ffffffff81072945>] do_group_exit+0x45/0xb0
[    0.866055]  [<ffffffff810729c4>] SyS_exit_group+0x14/0x20
[    0.866055]  [<ffffffff814e652e>] entry_SYSCALL_64_fastpath+0x12/0x71
[    0.866055] Kernel Offset: disabled
[    0.000000] Cannot get hvm parameter CONSOLE_EVTCHN (18): -22!
[    0.253821] Cannot get hvm parameter CONSOLE_EVTCHN (18): -22!
```
### Steps to reproduce

I don't have 100% steps to reproduce, but I assume this is related to `trace: warning` above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13839
