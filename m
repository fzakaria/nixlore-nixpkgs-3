From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating EC2 instances form 16.03 to 16.09 Breaks Booting
Date: Mon, 10 Oct 2016 03:12:31 +0000
Message-ID: <19412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19412
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boot log:
```
Xen Minimal OS!
  start_info: 0xd00000(VA)
    nr_pages: 0x6a400
  shared_inf: 0x7f1e1000(MA)
     pt_base: 0xd03000(VA)
nr_pt_frames: 0xb
    mfn_list: 0x9ae000(VA)
   mod_start: 0x0(VA)
     mod_len: 0
       flags: 0x0
    cmd_line: root=/dev/sda1 ro 4
  stack:      0x96d840-0x98d840
MM: Init
      _text: 0x0(VA)
     _etext: 0x7dc7d(VA)
   _erodata: 0x9a000(VA)
     _edata: 0x9fce0(VA)
stack start: 0x96d840(VA)
       _end: 0x9ade40(VA)
  start_pfn: d11
    max_pfn: 6a400
Mapping memory range 0x1000000 - 0x6a400000
setting 0x0-0x9a000 readonly
skipped 0x1000
MM: Initialise page allocator for 105c000(105c000)-6a400000(6a400000)
MM: done
Demand map pfns at 6a401000-206a401000.
Heap resides at 206a402000-406a402000.
Initialising timer interface
Initialising console ... done.
gnttab_table mapped at 0x6a401000.
Initialising scheduler
Thread "Idle": pointer: 0x206a402050, stack: 0x13d0000
Thread "xenstore": pointer: 0x206a402800, stack: 0x13e0000
xenbus initialised on irq 1 mfn 0xe896fe
Thread "shutdown": pointer: 0x206a402fb0, stack: 0x13f0000
Dummy main: start_info=0x98d940
Thread "main": pointer: 0x206a403760, stack: 0x6a000000
"main" "root=/dev/sda1" "ro" "4" 
vbd 2049 is hd0
******************* BLKFRONT for device/vbd/2049 **********


backend at /local/domain/0/backend/vbd/22577/2049
Failed to read /local/domain/0/backend/vbd/22577/2049/feature-barrier.
Failed to read /local/domain/0/backend/vbd/22577/2049/feature-flush-cache.
41943040 sectors of 512 bytes
**************************
vbd 2051 is hd1
******************* BLKFRONT for device/vbd/2051 **********


backend at /local/domain/0/backend/vbd/22577/2051
Failed to read /local/domain/0/backend/vbd/22577/2051/feature-barrier.
Failed to read /local/domain/0/backend/vbd/22577/2051/feature-flush-cache.
1835008 sectors of 512 bytes
**************************
vbd 2064 is hd2
******************* BLKFRONT for device/vbd/2064 **********


backend at /local/domain/0/backend/vbd/22577/2064
Failed to read /local/domain/0/backend/vbd/22577/2064/feature-barrier.
Failed to read /local/domain/0/backend/vbd/22577/2064/feature-flush-cache.
312705024 sectors of 512 bytes
**************************
Thread "kbdfront": pointer: 0x206a404850, stack: 0x6a010000
******************* FBFRONT for device/vfb/0 **********


******************* KBDFRONT for device/vkbd/0 **********


Failed to read device/vfb/0/backend-id.
Failed to read device/vkbd/0/backend-id.
error writing initialized: ENOENT
Abort transaction switching state
[H[J

    GNU GRUB  version 0.97  (1740800K lower / 0K upper memory)



[m[4;2H+-------------------------------------------------------------------------+[5;2H|[5;76H|[6;2H|[6;76H|[7;2H|[7;76H|[8;2H|[8;76H|[9;2H|[9;76H|[10;2H|[10;76H|[11;2H|[11;76H|[12;2H|[12;76H|[13;2H|[13;76H|[14;2H|[14;76H|[15;2H|[15;76H|[16;2H|[16;76H|[17;2H+-------------------------------------------------------------------------+[m

    Use the ^ and v keys to select which entry is highlighted.

    Press enter to boot the selected OS, 'e' to edit the

    commands before booting, or 'c' for a command-line.[5;78H [m[7m[5;3H NixOS - Default                                                         [5;75H[m[m[6;3H                                                                         [6;75H[m[m[7;3H                                                                         [7;75H[m[m[8;3H                                                                         [8;75H[m[m[9;3H                                                                         [9;75H[m[m[10;3H                                                                         [10;75H[m[m[11;3H                                                                         [11;75H[m[m[12;3H                                                                         [12;75H[m[m[13;3H                                                                         [13;75H[m[m[14;3H                                                                         [14;75H[m[m[15;3H                                                                         [15;75H[m[m[16;3H                                                                         [16;75H[m[16;78H [5;75H[H[J  Booting 'NixOS - Default'



root (hd0)

Error ENOENT when reading the backend path device/vkbd/0/backend
Thread "kbdfront" exited.
 Filesystem type is ext2fs, using whole disk

kernel /nix/store/vvabsbnxmh8nx6pq0bkk6vpsy5cqf9i5-linux-3.18.21/bzImage system

Config=/nix/store/344cvwh32kxf893bl98m4kc8x7qlz8iy-nixos-15.09.505.7adab11 init

=/nix/store/344cvwh32kxf893bl98m4kc8x7qlz8iy-nixos-15.09.505.7adab11/init panic

=1 boot.panic_on_fail loglevel=4

initrd /nix/store/rnxdnv1ydpacl03cwla262gblh5n2v2g-initrd/initrd



============= Init TPM Front ================
Tpmfront:Error Unable to read device/vtpm/0/backend-id during tpmfront initialization! error = ENOENT
Tpmfront:Info Shutting down tpmfront
close blk: backend=/local/domain/0/backend/vbd/22577/2049 node=device/vbd/2049
close blk: backend=/local/domain/0/backend/vbd/22577/2051 node=device/vbd/2051
close blk: backend=/local/domain/0/backend/vbd/22577/2064 node=device/vbd/2064
[32943231.603818] mce: Unable to init device /dev/mcelog (rc: -5)

[1;32m<<< NixOS Stage 1 >>>[0m

loading module xen-blkfront...
loading module fuse...
loading module dm_mod...
running udev...
starting version 217
starting device mapper and LVM...
checking /dev/disk/by-label/nixos...
fsck (busybox 1.23.2, )
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
nixos: clean, 49076/524288 files, 307282/2097152 blocks
resizing /dev/disk/by-label/nixos...
resize2fs 1.42.13 (17-May-2015)
Resizing the filesystem on /dev/disk/by-label/nixos to 5242880 (4k) blocks.
The filesystem on /dev/disk/by-label/nixos is now 5242880 (4k) blocks long.

mounting /dev/disk/by-label/nixos on /...
activating swap device /dev/xvda3...
mounting /dev/xvdb on /disk0...
checking /dev/xvdb...
fsck (busybox 1.23.2, )
[fsck.ext3 (1) -- /mnt-root/disk0] fsck.ext3 -a /dev/xvdb
/dev/xvdb: clean, 11/9773056 files, 661384/39088128 blocks
mounting /dev/xvdb on /disk0...

[1;32m<<< NixOS Stage 2 >>>[0m

[36112801.022659] i8042: No controller found
-----BEGIN SSH HOST KEY FINGERPRINTS-----
256 SHA256:XYy+lt5NFS7Z18xO9Y75BH1AmdcPT84SVWCCMi+WNyQ root@ip-10-43-143-132.ec2.internal (ED25519)
4096 SHA256:no5HvXuv4egz6uKD7VykFRjWdsYDQBYdVbRgzkf//Lg root@ip-10-43-143-132.ec2.internal (RSA)
-----END SSH HOST KEY FINGERPRINTS-----
[39397756.362585] i8042: No controller found
-----BEGIN SSH HOST KEY FINGERPRINTS-----
256 SHA256:XYy+lt5NFS7Z18xO9Y75BH1AmdcPT84SVWCCMi+WNyQ root@ip-10-43-143-132.ec2.internal (ED25519)
4096 SHA256:no5HvXuv4egz6uKD7VykFRjWdsYDQBYdVbRgzkf//Lg root@ip-10-43-143-132.ec2.internal (RSA)
-----END SSH HOST KEY FINGERPRINTS-----
[  OK  ] Stopped target Services Requiring IP Connectivity.
         Stopping Authorization Manager...
         Stopping D-Bus System Message Bus...
[  OK  ] Unset automount proc-sys-fs-binfmt_misc.automount.
         Stopping Nix Daemon...
[  OK  ] Stopped target Multi-User System.
[  OK  ] Stopped target Login Prompts.
[  OK  ] Stopped target Swap.
         Deactivating swap /dev/xvda3...
[  OK  ] Stopped Print SSH Host Key.
         Stopping Kernel Auditing...
         Stopping SSH Daemon...
[  OK  ] Stopped target Host and Network Name Lookups.
[  OK  ] Stopped Create Volatile Files and Directories.
[  OK  ] Stopped fixup permissions.
[  OK  ] Stopped target Timers.
[  OK  ] Stopped Daily Cleanup of Temporary Directories.
[  OK  ] Stopped fixup permissions.
         Stopping MySQL Server...
[  OK  ] Stopped target Local File Systems.
         Unmounting /disk0...
         Stopping Apache HTTPD...
[  OK  ] Stopped target System Time Synchronized.
         Stopping NTP Daemon...
         Unmounting /run/user/0...
         Stopping Session 95 of user root.
[  OK  ] Stopped trigger ghiss cron run.
         Stopping User Manager for UID 0...
[  OK  ] Stopped trigger ghiss cron run.
[  OK  ] Stopped trigger ghiss data dump.
         Unmounting /run/keys...
[  OK  ] Deactivated swap /dev/disk/by-uuid/...8ac-f90e-463f-a2c1-6f64ebb7f28e.
[  OK  ] Stopped D-Bus System Message Bus.
[  OK  ] Stopped SSH Daemon.
[  OK  ] Stopped NTP Daemon.
[  OK  ] Stopped Nix Daemon.
[  OK  ] Stopped Authorization Manager.
[  OK  ] Stopped User Manager for UID 0.
[  OK  ] Deactivated swap /dev/xvda3.
[  OK  ] Stopped Kernel Auditing.
[  OK  ] Stopped Session 95 of user root.
[  OK  ] Unmounted /disk0.
[  OK  ] Unmounted /run/user/0.
[  OK  ] Unmounted /run/keys.
[  OK  ] Removed slice User Slice of root.
         Stopping Permit User Sessions...
         Stopping Login Service...
[  OK  ] Stopped Apply EC2 Data.
[  OK  ] Stopped Login Service.
[  OK  ] Stopped Permit User Sessions.
[  OK  ] Stopped target User and Group Name Lookups.
         Stopping Name Service Cache Daemon...
[  OK  ] Stopped target Remote File Systems.
[  OK  ] Stopped target Remote File Systems (Pre).
[  OK  ] Stopped Name Service Cache Daemon.
[  OK  ] Stopped MySQL Server.
[  OK  ] Stopped Apache HTTPD.
[  OK  ] Stopped target Network.
         Stopping DHCP Client...
[  OK  ] Stopped Extra networking commands..
[  OK  ] Stopped Networking Setup.
[  OK  ] Stopped target Security Keys.
[  OK  ] Stopped DHCP Client.
[  OK  ] Stopped target All Network Interfaces.
[  OK  ] Stopped target Network (Pre).
         Stopping Firewall...
[  OK  ] Stopped Firewall.
[  OK  ] Stopped target Basic System.
[  OK  ] Stopped target Paths.
[  OK  ] Stopped trigger ghiss new run.
[  OK  ] Stopped trigger ghiss stats-new run.
[  OK  ] Stopped Forward Password Requests to Wall Directory Watch.
[  OK  ] Stopped Dispatch Password Requests to Console Directory Watch.
[  OK  ] Stopped target Sockets.
[  OK  ] Closed Nix Daemon Socket.
[  OK  ] Closed D-Bus System Message Bus Socket.
         Unmounting /tmp...
[  OK  ] Stopped target Slices.
[  OK  ] Removed slice User and Session Slice.
[  OK  ] Stopped target System Initialization.
         Stopping Load/Save Random Seed...
         Stopping Update UTMP about System Boot/Shutdown...
[  OK  ] Stopped Apply Kernel Variables.
[  OK  ] Stopped Setup Virtual Console.
[  OK  ] Stopped Load Kernel Modules.
[  OK  ] Unmounted /tmp.
[  OK  ] Stopped Load/Save Random Seed.
[  OK  ] Stopped Update UTMP about System Boot/Shutdown.
         Unmounting /var...
[FAILED] Failed unmounting /var.
[  OK  ] Reached target Unmount All Filesystems.
         Starting mdadm-shutdown.service...
[  OK  ] Stopped target Local File Systems (Pre).
[  OK  ] Stopped Create Static Device Nodes in /dev.
[  OK  ] Stopped Remount Root and Kernel File Systems.
[  OK  ] Reached target Shutdown.
[39523531.327095] reboot: Restarting system
Xen Minimal OS!
  start_info: 0xd00000(VA)
    nr_pages: 0x6a400
  shared_inf: 0x7f1e1000(MA)
     pt_base: 0xd03000(VA)
nr_pt_frames: 0xb
    mfn_list: 0x9ae000(VA)
   mod_start: 0x0(VA)
     mod_len: 0
       flags: 0x0
    cmd_line: root=/dev/sda1 ro 4
  stack:      0x96d840-0x98d840
MM: Init
      _text: 0x0(VA)
     _etext: 0x7dc7d(VA)
   _erodata: 0x9a000(VA)
     _edata: 0x9fce0(VA)
stack start: 0x96d840(VA)
       _end: 0x9ade40(VA)
  start_pfn: d11
    max_pfn: 6a400
Mapping memory range 0x1000000 - 0x6a400000
setting 0x0-0x9a000 readonly
skipped 0x1000
MM: Initialise page allocator for 105c000(105c000)-6a400000(6a400000)
MM: done
Demand map pfns at 6a401000-206a401000.
Heap resides at 206a402000-406a402000.
Initialising timer interface
Initialising console ... done.
gnttab_table mapped at 0x6a401000.
Initialising scheduler
Thread "Idle": pointer: 0x206a402050, stack: 0x13d0000
Thread "xenstore": pointer: 0x206a402800, stack: 0x13e0000
xenbus initialised on irq 1 mfn 0xe896fe
Thread "shutdown": pointer: 0x206a402fb0, stack: 0x13f0000
Dummy main: start_info=0x98d940
Thread "main": pointer: 0x206a403760, stack: 0x6a000000
"main" "root=/dev/sda1" "ro" "4" 
vbd 2049 is hd0
******************* BLKFRONT for device/vbd/2049 **********


backend at /local/domain/0/backend/vbd/27115/2049
Failed to read /local/domain/0/backend/vbd/27115/2049/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27115/2049/feature-flush-cache.
41943040 sectors of 512 bytes
**************************
vbd 2051 is hd1
******************* BLKFRONT for device/vbd/2051 **********


backend at /local/domain/0/backend/vbd/27115/2051
Failed to read /local/domain/0/backend/vbd/27115/2051/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27115/2051/feature-flush-cache.
1835008 sectors of 512 bytes
**************************
vbd 2064 is hd2
******************* BLKFRONT for device/vbd/2064 **********


backend at /local/domain/0/backend/vbd/27115/2064
Failed to read /local/domain/0/backend/vbd/27115/2064/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27115/2064/feature-flush-cache.
312705024 sectors of 512 bytes
**************************
[H[J

    GNU GRUB  version 0.97  (1740800K lower / 0K upper memory)



[m[4;2H+-------------------------------------------------------------------------+[5;2H|[5;76H|[6;2H|[6;76H|[7;2H|[7;76H|[8;2H|[8;76H|[9;2H|[9;76H|[10;2H|[10;76H|[11;2H|[11;76H|[12;2H|[12;76H|[13;2H|[13;76H|[14;2H|[14;76H|[15;2H|[15;76H|[16;2H|[16;76H|[17;2H+-------------------------------------------------------------------------+[m

    Use the ^ and v keys to select which entry is highlighted.

    Press enter to boot the selected OS, 'e' to edit the

    commands before booting, or 'c' for a command-line.[5;78H [m[7m[5;3H NixOS - Default                                                         [5;75H[m[m[6;3H                                                                         [6;75H[m[m[7;3H                                                                         [7;75H[m[m[8;3H                                                                         [8;75H[m[m[9;3H                                                                         [9;75H[m[m[10;3H                                                                         [10;75H[m[m[11;3H                                                                         [11;75H[m[m[12;3H                                                                         [12;75H[m[m[13;3H                                                                         [13;75H[m[m[14;3H                                                                         [14;75H[m[m[15;3H                                                                         [15;75H[m[m[16;3H                                                                         [16;75H[m[16;78H [5;75H[H[J  Booting 'NixOS - Default'



root (hd0)

 Filesystem type is ext2fs, using whole disk

kernel /boot/kernels/x58d7k8lczvh4qsqaj4jky1hzpc788b4-linux-4.4.23-bzImage syst

emConfig=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.6

95.45b2a6d init=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-

16.09.695.45b2a6d/init panic=1 boot.panic_on_fail loglevel=4

initrd /boot/kernels/igw5dn4ipw45jdfkzhfknpbqgzhbzmcn-initrd-initrd



============= Init TPM Front ================
Tpmfront:Error Unable to read device/vtpm/0/backend-id during tpmfront initialization! error = ENOENT
Tpmfront:Info Shutting down tpmfront
close blk: backend=/local/domain/0/backend/vbd/27115/2049 node=device/vbd/2049
close blk: backend=/local/domain/0/backend/vbd/27115/2051 node=device/vbd/2051
close blk: backend=/local/domain/0/backend/vbd/27115/2064 node=device/vbd/2064
[39523572.350432] dmi: Firmware registration failed.
[39523572.435584] mce: Unable to init device /dev/mcelog (rc: -5)

[1;32m<<< NixOS Stage 1 >>>[0m

loading module xen-blkfront...
loading module xen-netfront...
loading module fuse...
loading module dm_mod...
loading module af_packet...
running udev...
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
%Gbringing up network interface eth0...
bringing up network interface lo...
acquiring IP address via DHCP...
udhcpc (v1.24.2) started
Sending discover...
Sending select for 10.43.143.132...
Lease of 10.43.143.132 obtained, lease time 86400
networking is up!
starting device mapper and LVM...
checking /dev/disk/by-label/nixos...
fsck (busybox 1.24.2, )
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
nixos: clean, 49219/1310720 files, 360671/5242880 blocks
resizing /dev/disk/by-label/nixos...
resize2fs 1.42.13 (17-May-2015)
Please run 'e2fsck -f /dev/disk/by-label/nixos' first.

mounting /dev/disk/by-label/nixos on /...
getting EC2 instance metadata...
activating swap device /dev/xvda3...
mounting /dev/xvdb on /disk0...
checking /dev/xvdb...
fsck (busybox 1.24.2, )
[fsck.ext3 (1) -- /mnt-root/disk0] fsck.ext3 -a /dev/xvdb
/dev/xvdb: clean, 195890/9773056 files, 2530122/39088128 blocks
mounting /dev/xvdb on /disk0...
switch_root: can't execute '/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.695.45b2a6d/init': No such file or directory
[39523574.060966] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[39523574.060966] 
[39523574.060985] CPU: 0 PID: 1 Comm: switch_root Not tainted 4.4.23 #1-NixOS
[39523574.060992]  0000000000000000 ffff880067bdfe18 ffffffff812ceb33 ffffffff8171f490
[39523574.061002]  ffff880067bdfea8 ffff880067bdfe98 ffffffff8115a158 ffffffff00000010
[39523574.061010]  ffff880067bdfea8 ffff880067bdfe40 ffffffff8115325e 0000000000000100
[39523574.061018] Call Trace:
[39523574.061032]  [<ffffffff812ceb33>] dump_stack+0x63/0x90
[39523574.061042]  [<ffffffff8115a158>] panic+0xc4/0x1fc
[39523574.061048]  [<ffffffff8115325e>] ? perf_event_exit_task+0xbe/0x350
[39523574.061056]  [<ffffffff81074062>] do_exit+0xae2/0xaf0
[39523574.061062]  [<ffffffff810740f3>] do_group_exit+0x43/0xb0
[39523574.061068]  [<ffffffff81074174>] SyS_exit_group+0x14/0x20
[39523574.061078]  [<ffffffff81500bae>] entry_SYSCALL_64_fastpath+0x12/0x6d
[39523574.061086] Kernel Offset: disabled
Xen Minimal OS!
  start_info: 0xd00000(VA)
    nr_pages: 0x6a400
  shared_inf: 0x7f1e1000(MA)
     pt_base: 0xd03000(VA)
nr_pt_frames: 0xb
    mfn_list: 0x9ae000(VA)
   mod_start: 0x0(VA)
     mod_len: 0
       flags: 0x0
    cmd_line: root=/dev/sda1 ro 4
  stack:      0x96d840-0x98d840
MM: Init
      _text: 0x0(VA)
     _etext: 0x7dc7d(VA)
   _erodata: 0x9a000(VA)
     _edata: 0x9fce0(VA)
stack start: 0x96d840(VA)
       _end: 0x9ade40(VA)
  start_pfn: d11
    max_pfn: 6a400
Mapping memory range 0x1000000 - 0x6a400000
setting 0x0-0x9a000 readonly
skipped 0x1000
MM: Initialise page allocator for 105c000(105c000)-6a400000(6a400000)
MM: done
Demand map pfns at 6a401000-206a401000.
Heap resides at 206a402000-406a402000.
Initialising timer interface
Initialising console ... done.
gnttab_table mapped at 0x6a401000.
Initialising scheduler
Thread "Idle": pointer: 0x206a402050, stack: 0x13d0000
Thread "xenstore": pointer: 0x206a402800, stack: 0x13e0000
xenbus initialised on irq 1 mfn 0xe896fe
Thread "shutdown": pointer: 0x206a402fb0, stack: 0x13f0000
Dummy main: start_info=0x98d940
Thread "main": pointer: 0x206a403760, stack: 0x6a000000
"main" "root=/dev/sda1" "ro" "4" 
vbd 2049 is hd0
******************* BLKFRONT for device/vbd/2049 **********


backend at /local/domain/0/backend/vbd/27116/2049
Failed to read /local/domain/0/backend/vbd/27116/2049/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27116/2049/feature-flush-cache.
41943040 sectors of 512 bytes
**************************
vbd 2051 is hd1
******************* BLKFRONT for device/vbd/2051 **********


backend at /local/domain/0/backend/vbd/27116/2051
Failed to read /local/domain/0/backend/vbd/27116/2051/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27116/2051/feature-flush-cache.
1835008 sectors of 512 bytes
**************************
vbd 2064 is hd2
******************* BLKFRONT for device/vbd/2064 **********


backend at /local/domain/0/backend/vbd/27116/2064
Failed to read /local/domain/0/backend/vbd/27116/2064/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27116/2064/feature-flush-cache.
312705024 sectors of 512 bytes
**************************
[H[J

    GNU GRUB  version 0.97  (1740800K lower / 0K upper memory)



[m[4;2H+-------------------------------------------------------------------------+[5;2H|[5;76H|[6;2H|[6;76H|[7;2H|[7;76H|[8;2H|[8;76H|[9;2H|[9;76H|[10;2H|[10;76H|[11;2H|[11;76H|[12;2H|[12;76H|[13;2H|[13;76H|[14;2H|[14;76H|[15;2H|[15;76H|[16;2H|[16;76H|[17;2H+-------------------------------------------------------------------------+[m

    Use the ^ and v keys to select which entry is highlighted.

    Press enter to boot the selected OS, 'e' to edit the

    commands before booting, or 'c' for a command-line.[5;78H [m[7m[5;3H NixOS - Default                                                         [5;75H[m[m[6;3H                                                                         [6;75H[m[m[7;3H                                                                         [7;75H[m[m[8;3H                                                                         [8;75H[m[m[9;3H                                                                         [9;75H[m[m[10;3H                                                                         [10;75H[m[m[11;3H                                                                         [11;75H[m[m[12;3H                                                                         [12;75H[m[m[13;3H                                                                         [13;75H[m[m[14;3H                                                                         [14;75H[m[m[15;3H                                                                         [15;75H[m[m[16;3H                                                                         [16;75H[m[16;78H [5;75H[H[J  Booting 'NixOS - Default'



root (hd0)

 Filesystem type is ext2fs, using whole disk

kernel /boot/kernels/x58d7k8lczvh4qsqaj4jky1hzpc788b4-linux-4.4.23-bzImage syst

emConfig=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.6

95.45b2a6d init=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-

16.09.695.45b2a6d/init panic=1 boot.panic_on_fail loglevel=4

initrd /boot/kernels/igw5dn4ipw45jdfkzhfknpbqgzhbzmcn-initrd-initrd



============= Init TPM Front ================
Tpmfront:Error Unable to read device/vtpm/0/backend-id during tpmfront initialization! error = ENOENT
Tpmfront:Info Shutting down tpmfront
close blk: backend=/local/domain/0/backend/vbd/27116/2049 node=device/vbd/2049
close blk: backend=/local/domain/0/backend/vbd/27116/2051 node=device/vbd/2051
close blk: backend=/local/domain/0/backend/vbd/27116/2064 node=device/vbd/2064
[39523610.436600] dmi: Firmware registration failed.
[39523610.509253] mce: Unable to init device /dev/mcelog (rc: -5)

[1;32m<<< NixOS Stage 1 >>>[0m

loading module xen-blkfront...
loading module xen-netfront...
loading module fuse...
loading module dm_mod...
loading module af_packet...
running udev...
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
%Gbringing up network interface eth0...
bringing up network interface lo...
acquiring IP address via DHCP...
udhcpc (v1.24.2) started
Sending discover...
Sending select for 10.43.143.132...
Lease of 10.43.143.132 obtained, lease time 86400
networking is up!
starting device mapper and LVM...
checking /dev/disk/by-label/nixos...
fsck (busybox 1.24.2, )
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
nixos: recovering journal
nixos: clean, 49219/1310720 files, 360671/5242880 blocks
resizing /dev/disk/by-label/nixos...
resize2fs 1.42.13 (17-May-2015)
Please run 'e2fsck -f /dev/disk/by-label/nixos' first.

mounting /dev/disk/by-label/nixos on /...
getting EC2 instance metadata...
activating swap device /dev/xvda3...
mounting /dev/xvdb on /disk0...
checking /dev/xvdb...
fsck (busybox 1.24.2, )
[fsck.ext3 (1) -- /mnt-root/disk0] fsck.ext3 -a /dev/xvdb
/dev/xvdb: recovering journal
/dev/xvdb: clean, 195890/9773056 files, 2530122/39088128 blocks
mounting /dev/xvdb on /disk0...
switch_root: can't execute '/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.695.45b2a6d/init': No such file or directory
[39523612.123934] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[39523612.123934] 
[39523612.123954] CPU: 0 PID: 1 Comm: switch_root Not tainted 4.4.23 #1-NixOS
[39523612.123961]  0000000000000000 ffff880067bdfe18 ffffffff812ceb33 ffffffff8171f490
[39523612.123971]  ffff880067bdfea8 ffff880067bdfe98 ffffffff8115a158 ffffffff00000010
[39523612.123979]  ffff880067bdfea8 ffff880067bdfe40 ffffffff8115325e 0000000000000100
[39523612.123988] Call Trace:
[39523612.124002]  [<ffffffff812ceb33>] dump_stack+0x63/0x90
[39523612.124011]  [<ffffffff8115a158>] panic+0xc4/0x1fc
[39523612.124018]  [<ffffffff8115325e>] ? perf_event_exit_task+0xbe/0x350
[39523612.124026]  [<ffffffff81074062>] do_exit+0xae2/0xaf0
[39523612.124031]  [<ffffffff810740f3>] do_group_exit+0x43/0xb0
[39523612.124037]  [<ffffffff81074174>] SyS_exit_group+0x14/0x20
[39523612.124047]  [<ffffffff81500bae>] entry_SYSCALL_64_fastpath+0x12/0x6d
[39523612.124056] Kernel Offset: disabled
Xen Minimal OS!
  start_info: 0xd00000(VA)
    nr_pages: 0x6a400
  shared_inf: 0x7f1e1000(MA)
     pt_base: 0xd03000(VA)
nr_pt_frames: 0xb
    mfn_list: 0x9ae000(VA)
   mod_start: 0x0(VA)
     mod_len: 0
       flags: 0x0
    cmd_line: root=/dev/sda1 ro 4
  stack:      0x96d840-0x98d840
MM: Init
      _text: 0x0(VA)
     _etext: 0x7dc7d(VA)
   _erodata: 0x9a000(VA)
     _edata: 0x9fce0(VA)
stack start: 0x96d840(VA)
       _end: 0x9ade40(VA)
  start_pfn: d11
    max_pfn: 6a400
Mapping memory range 0x1000000 - 0x6a400000
setting 0x0-0x9a000 readonly
skipped 0x1000
MM: Initialise page allocator for 105c000(105c000)-6a400000(6a400000)
MM: done
Demand map pfns at 6a401000-206a401000.
Heap resides at 206a402000-406a402000.
Initialising timer interface
Initialising console ... done.
gnttab_table mapped at 0x6a401000.
Initialising scheduler
Thread "Idle": pointer: 0x206a402050, stack: 0x13d0000
Thread "xenstore": pointer: 0x206a402800, stack: 0x13e0000
xenbus initialised on irq 1 mfn 0xe896fe
Thread "shutdown": pointer: 0x206a402fb0, stack: 0x13f0000
Dummy main: start_info=0x98d940
Thread "main": pointer: 0x206a403760, stack: 0x6a000000
"main" "root=/dev/sda1" "ro" "4" 
vbd 2049 is hd0
******************* BLKFRONT for device/vbd/2049 **********


backend at /local/domain/0/backend/vbd/27117/2049
Failed to read /local/domain/0/backend/vbd/27117/2049/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27117/2049/feature-flush-cache.
41943040 sectors of 512 bytes
**************************
vbd 2051 is hd1
******************* BLKFRONT for device/vbd/2051 **********


backend at /local/domain/0/backend/vbd/27117/2051
Failed to read /local/domain/0/backend/vbd/27117/2051/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27117/2051/feature-flush-cache.
1835008 sectors of 512 bytes
**************************
vbd 2064 is hd2
******************* BLKFRONT for device/vbd/2064 **********


backend at /local/domain/0/backend/vbd/27117/2064
Failed to read /local/domain/0/backend/vbd/27117/2064/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27117/2064/feature-flush-cache.
312705024 sectors of 512 bytes
**************************
[H[J

    GNU GRUB  version 0.97  (1740800K lower / 0K upper memory)



[m[4;2H+-------------------------------------------------------------------------+[5;2H|[5;76H|[6;2H|[6;76H|[7;2H|[7;76H|[8;2H|[8;76H|[9;2H|[9;76H|[10;2H|[10;76H|[11;2H|[11;76H|[12;2H|[12;76H|[13;2H|[13;76H|[14;2H|[14;76H|[15;2H|[15;76H|[16;2H|[16;76H|[17;2H+-------------------------------------------------------------------------+[m

    Use the ^ and v keys to select which entry is highlighted.

    Press enter to boot the selected OS, 'e' to edit the

    commands before booting, or 'c' for a command-line.[5;78H [m[7m[5;3H NixOS - Default                                                         [5;75H[m[m[6;3H                                                                         [6;75H[m[m[7;3H                                                                         [7;75H[m[m[8;3H                                                                         [8;75H[m[m[9;3H                                                                         [9;75H[m[m[10;3H                                                                         [10;75H[m[m[11;3H                                                                         [11;75H[m[m[12;3H                                                                         [12;75H[m[m[13;3H                                                                         [13;75H[m[m[14;3H                                                                         [14;75H[m[m[15;3H                                                                         [15;75H[m[m[16;3H                                                                         [16;75H[m[16;78H [5;75H[H[J  Booting 'NixOS - Default'



root (hd0)

 Filesystem type is ext2fs, using whole disk

kernel /boot/kernels/x58d7k8lczvh4qsqaj4jky1hzpc788b4-linux-4.4.23-bzImage syst

emConfig=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.6

95.45b2a6d init=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-

16.09.695.45b2a6d/init panic=1 boot.panic_on_fail loglevel=4

initrd /boot/kernels/igw5dn4ipw45jdfkzhfknpbqgzhbzmcn-initrd-initrd



============= Init TPM Front ================
Tpmfront:Error Unable to read device/vtpm/0/backend-id during tpmfront initialization! error = ENOENT
Tpmfront:Info Shutting down tpmfront
close blk: backend=/local/domain/0/backend/vbd/27117/2049 node=device/vbd/2049
close blk: backend=/local/domain/0/backend/vbd/27117/2051 node=device/vbd/2051
close blk: backend=/local/domain/0/backend/vbd/27117/2064 node=device/vbd/2064
[39523648.445525] dmi: Firmware registration failed.
[39523648.506326] mce: Unable to init device /dev/mcelog (rc: -5)

[1;32m<<< NixOS Stage 1 >>>[0m

loading module xen-blkfront...
loading module xen-netfront...
loading module fuse...
loading module dm_mod...
loading module af_packet...
running udev...
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
%Gbringing up network interface eth0...
bringing up network interface lo...
acquiring IP address via DHCP...
udhcpc (v1.24.2) started
Sending discover...
Sending select for 10.43.143.132...
Lease of 10.43.143.132 obtained, lease time 86400
networking is up!
starting device mapper and LVM...
checking /dev/disk/by-label/nixos...
fsck (busybox 1.24.2, )
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
nixos: recovering journal
nixos: clean, 49219/1310720 files, 360671/5242880 blocks
resizing /dev/disk/by-label/nixos...
resize2fs 1.42.13 (17-May-2015)
Please run 'e2fsck -f /dev/disk/by-label/nixos' first.

mounting /dev/disk/by-label/nixos on /...
getting EC2 instance metadata...
activating swap device /dev/xvda3...
mounting /dev/xvdb on /disk0...
checking /dev/xvdb...
fsck (busybox 1.24.2, )
[fsck.ext3 (1) -- /mnt-root/disk0] fsck.ext3 -a /dev/xvdb
/dev/xvdb: recovering journal
/dev/xvdb: clean, 195890/9773056 files, 2530122/39088128 blocks
mounting /dev/xvdb on /disk0...
switch_root: can't execute '/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.695.45b2a6d/init': No such file or directory
[39523650.155950] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[39523650.155950] 
[39523650.155969] CPU: 0 PID: 1 Comm: switch_root Not tainted 4.4.23 #1-NixOS
[39523650.155976]  0000000000000000 ffff880067bdfe18 ffffffff812ceb33 ffffffff8171f490
[39523650.155986]  ffff880067bdfea8 ffff880067bdfe98 ffffffff8115a158 ffffffff00000010
[39523650.155994]  ffff880067bdfea8 ffff880067bdfe40 ffffffff8115325e 0000000000000100
[39523650.156003] Call Trace:
[39523650.156017]  [<ffffffff812ceb33>] dump_stack+0x63/0x90
[39523650.156027]  [<ffffffff8115a158>] panic+0xc4/0x1fc
[39523650.156034]  [<ffffffff8115325e>] ? perf_event_exit_task+0xbe/0x350
[39523650.156042]  [<ffffffff81074062>] do_exit+0xae2/0xaf0
[39523650.156048]  [<ffffffff810740f3>] do_group_exit+0x43/0xb0
[39523650.156053]  [<ffffffff81074174>] SyS_exit_group+0x14/0x20
[39523650.156063]  [<ffffffff81500bae>] entry_SYSCALL_64_fastpath+0x12/0x6d
[39523650.156071] Kernel Offset: disabled
Xen Minimal OS!
  start_info: 0xd00000(VA)
    nr_pages: 0x6a400
  shared_inf: 0x7f1e1000(MA)
     pt_base: 0xd03000(VA)
nr_pt_frames: 0xb
    mfn_list: 0x9ae000(VA)
   mod_start: 0x0(VA)
     mod_len: 0
       flags: 0x0
    cmd_line: root=/dev/sda1 ro 4
  stack:      0x96d840-0x98d840
MM: Init
      _text: 0x0(VA)
     _etext: 0x7dc7d(VA)
   _erodata: 0x9a000(VA)
     _edata: 0x9fce0(VA)
stack start: 0x96d840(VA)
       _end: 0x9ade40(VA)
  start_pfn: d11
    max_pfn: 6a400
Mapping memory range 0x1000000 - 0x6a400000
setting 0x0-0x9a000 readonly
skipped 0x1000
MM: Initialise page allocator for 105c000(105c000)-6a400000(6a400000)
MM: done
Demand map pfns at 6a401000-206a401000.
Heap resides at 206a402000-406a402000.
Initialising timer interface
Initialising console ... done.
gnttab_table mapped at 0x6a401000.
Initialising scheduler
Thread "Idle": pointer: 0x206a402050, stack: 0x13d0000
Thread "xenstore": pointer: 0x206a402800, stack: 0x13e0000
xenbus initialised on irq 1 mfn 0xe896fe
Thread "shutdown": pointer: 0x206a402fb0, stack: 0x13f0000
Dummy main: start_info=0x98d940
Thread "main": pointer: 0x206a403760, stack: 0x6a000000
"main" "root=/dev/sda1" "ro" "4" 
vbd 2049 is hd0
******************* BLKFRONT for device/vbd/2049 **********


backend at /local/domain/0/backend/vbd/27118/2049
Failed to read /local/domain/0/backend/vbd/27118/2049/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27118/2049/feature-flush-cache.
41943040 sectors of 512 bytes
**************************
vbd 2051 is hd1
******************* BLKFRONT for device/vbd/2051 **********


backend at /local/domain/0/backend/vbd/27118/2051
Failed to read /local/domain/0/backend/vbd/27118/2051/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27118/2051/feature-flush-cache.
1835008 sectors of 512 bytes
**************************
vbd 2064 is hd2
******************* BLKFRONT for device/vbd/2064 **********


backend at /local/domain/0/backend/vbd/27118/2064
Failed to read /local/domain/0/backend/vbd/27118/2064/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27118/2064/feature-flush-cache.
312705024 sectors of 512 bytes
**************************
[H[J

    GNU GRUB  version 0.97  (1740800K lower / 0K upper memory)



[m[4;2H+-------------------------------------------------------------------------+[5;2H|[5;76H|[6;2H|[6;76H|[7;2H|[7;76H|[8;2H|[8;76H|[9;2H|[9;76H|[10;2H|[10;76H|[11;2H|[11;76H|[12;2H|[12;76H|[13;2H|[13;76H|[14;2H|[14;76H|[15;2H|[15;76H|[16;2H|[16;76H|[17;2H+-------------------------------------------------------------------------+[m

    Use the ^ and v keys to select which entry is highlighted.

    Press enter to boot the selected OS, 'e' to edit the

    commands before booting, or 'c' for a command-line.[5;78H [m[7m[5;3H NixOS - Default                                                         [5;75H[m[m[6;3H                                                                         [6;75H[m[m[7;3H                                                                         [7;75H[m[m[8;3H                                                                         [8;75H[m[m[9;3H                                                                         [9;75H[m[m[10;3H                                                                         [10;75H[m[m[11;3H                                                                         [11;75H[m[m[12;3H                                                                         [12;75H[m[m[13;3H                                                                         [13;75H[m[m[14;3H                                                                         [14;75H[m[m[15;3H                                                                         [15;75H[m[m[16;3H                                                                         [16;75H[m[16;78H [5;75H[H[J  Booting 'NixOS - Default'



root (hd0)

 Filesystem type is ext2fs, using whole disk

kernel /boot/kernels/x58d7k8lczvh4qsqaj4jky1hzpc788b4-linux-4.4.23-bzImage syst

emConfig=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.6

95.45b2a6d init=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-

16.09.695.45b2a6d/init panic=1 boot.panic_on_fail loglevel=4

initrd /boot/kernels/igw5dn4ipw45jdfkzhfknpbqgzhbzmcn-initrd-initrd



============= Init TPM Front ================
Tpmfront:Error Unable to read device/vtpm/0/backend-id during tpmfront initialization! error = ENOENT
Tpmfront:Info Shutting down tpmfront
close blk: backend=/local/domain/0/backend/vbd/27118/2049 node=device/vbd/2049
close blk: backend=/local/domain/0/backend/vbd/27118/2051 node=device/vbd/2051
close blk: backend=/local/domain/0/backend/vbd/27118/2064 node=device/vbd/2064
[39523687.037187] dmi: Firmware registration failed.
[39523687.122845] mce: Unable to init device /dev/mcelog (rc: -5)

[1;32m<<< NixOS Stage 1 >>>[0m

loading module xen-blkfront...
loading module xen-netfront...
loading module fuse...
loading module dm_mod...
loading module af_packet...
running udev...
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
%Gbringing up network interface eth0...
bringing up network interface lo...
acquiring IP address via DHCP...
udhcpc (v1.24.2) started
Sending discover...
Sending select for 10.43.143.132...
Lease of 10.43.143.132 obtained, lease time 86400
networking is up!
starting device mapper and LVM...
checking /dev/disk/by-label/nixos...
fsck (busybox 1.24.2, )
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
nixos: recovering journal
nixos: clean, 49219/1310720 files, 360671/5242880 blocks
resizing /dev/disk/by-label/nixos...
resize2fs 1.42.13 (17-May-2015)
Please run 'e2fsck -f /dev/disk/by-label/nixos' first.

mounting /dev/disk/by-label/nixos on /...
getting EC2 instance metadata...
activating swap device /dev/xvda3...
mounting /dev/xvdb on /disk0...
checking /dev/xvdb...
fsck (busybox 1.24.2, )
[fsck.ext3 (1) -- /mnt-root/disk0] fsck.ext3 -a /dev/xvdb
/dev/xvdb: recovering journal
/dev/xvdb: clean, 195890/9773056 files, 2530122/39088128 blocks
mounting /dev/xvdb on /disk0...
switch_root: can't execute '/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.695.45b2a6d/init': No such file or directory
[39523688.878294] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[39523688.878294] 
[39523688.878315] CPU: 0 PID: 1 Comm: switch_root Not tainted 4.4.23 #1-NixOS
[39523688.878325]  0000000000000000 ffff880067bdfe18 ffffffff812ceb33 ffffffff8171f490
[39523688.878339]  ffff880067bdfea8 ffff880067bdfe98 ffffffff8115a158 ffffffff00000010
[39523688.878351]  ffff880067bdfea8 ffff880067bdfe40 ffffffff8115325e 0000000000000100
[39523688.878363] Call Trace:
[39523688.878380]  [<ffffffff812ceb33>] dump_stack+0x63/0x90
[39523688.878394]  [<ffffffff8115a158>] panic+0xc4/0x1fc
[39523688.878403]  [<ffffffff8115325e>] ? perf_event_exit_task+0xbe/0x350
[39523688.878414]  [<ffffffff81074062>] do_exit+0xae2/0xaf0
[39523688.878422]  [<ffffffff810740f3>] do_group_exit+0x43/0xb0
[39523688.878431]  [<ffffffff81074174>] SyS_exit_group+0x14/0x20
[39523688.878444]  [<ffffffff81500bae>] entry_SYSCALL_64_fastpath+0x12/0x6d
[39523688.878455] Kernel Offset: disabled
Xen Minimal OS!
  start_info: 0xd00000(VA)
    nr_pages: 0x6a400
  shared_inf: 0x7f1e1000(MA)
     pt_base: 0xd03000(VA)
nr_pt_frames: 0xb
    mfn_list: 0x9ae000(VA)
   mod_start: 0x0(VA)
     mod_len: 0
       flags: 0x0
    cmd_line: root=/dev/sda1 ro 4
  stack:      0x96d840-0x98d840
MM: Init
      _text: 0x0(VA)
     _etext: 0x7dc7d(VA)
   _erodata: 0x9a000(VA)
     _edata: 0x9fce0(VA)
stack start: 0x96d840(VA)
       _end: 0x9ade40(VA)
  start_pfn: d11
    max_pfn: 6a400
Mapping memory range 0x1000000 - 0x6a400000
setting 0x0-0x9a000 readonly
skipped 0x1000
MM: Initialise page allocator for 105c000(105c000)-6a400000(6a400000)
MM: done
Demand map pfns at 6a401000-206a401000.
Heap resides at 206a402000-406a402000.
Initialising timer interface
Initialising console ... done.
gnttab_table mapped at 0x6a401000.
Initialising scheduler
Thread "Idle": pointer: 0x206a402050, stack: 0x13d0000
Thread "xenstore": pointer: 0x206a402800, stack: 0x13e0000
xenbus initialised on irq 1 mfn 0xe896fe
Thread "shutdown": pointer: 0x206a402fb0, stack: 0x13f0000
Dummy main: start_info=0x98d940
Thread "main": pointer: 0x206a403760, stack: 0x6a000000
"main" "root=/dev/sda1" "ro" "4" 
vbd 2049 is hd0
******************* BLKFRONT for device/vbd/2049 **********


backend at /local/domain/0/backend/vbd/27119/2049
Failed to read /local/domain/0/backend/vbd/27119/2049/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27119/2049/feature-flush-cache.
41943040 sectors of 512 bytes
**************************
vbd 2051 is hd1
******************* BLKFRONT for device/vbd/2051 **********


backend at /local/domain/0/backend/vbd/27119/2051
Failed to read /local/domain/0/backend/vbd/27119/2051/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27119/2051/feature-flush-cache.
1835008 sectors of 512 bytes
**************************
vbd 2064 is hd2
******************* BLKFRONT for device/vbd/2064 **********


backend at /local/domain/0/backend/vbd/27119/2064
Failed to read /local/domain/0/backend/vbd/27119/2064/feature-barrier.
Failed to read /local/domain/0/backend/vbd/27119/2064/feature-flush-cache.
312705024 sectors of 512 bytes
**************************
[H[J

    GNU GRUB  version 0.97  (1740800K lower / 0K upper memory)



[m[4;2H+-------------------------------------------------------------------------+[5;2H|[5;76H|[6;2H|[6;76H|[7;2H|[7;76H|[8;2H|[8;76H|[9;2H|[9;76H|[10;2H|[10;76H|[11;2H|[11;76H|[12;2H|[12;76H|[13;2H|[13;76H|[14;2H|[14;76H|[15;2H|[15;76H|[16;2H|[16;76H|[17;2H+-------------------------------------------------------------------------+[m

    Use the ^ and v keys to select which entry is highlighted.

    Press enter to boot the selected OS, 'e' to edit the

    commands before booting, or 'c' for a command-line.[5;78H [m[7m[5;3H NixOS - Default                                                         [5;75H[m[m[6;3H                                                                         [6;75H[m[m[7;3H                                                                         [7;75H[m[m[8;3H                                                                         [8;75H[m[m[9;3H                                                                         [9;75H[m[m[10;3H                                                                         [10;75H[m[m[11;3H                                                                         [11;75H[m[m[12;3H                                                                         [12;75H[m[m[13;3H                                                                         [13;75H[m[m[14;3H                                                                         [14;75H[m[m[15;3H                                                                         [15;75H[m[m[16;3H                                                                         [16;75H[m[16;78H [5;75H[H[J  Booting 'NixOS - Default'



root (hd0)

 Filesystem type is ext2fs, using whole disk

kernel /boot/kernels/x58d7k8lczvh4qsqaj4jky1hzpc788b4-linux-4.4.23-bzImage syst

emConfig=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.6

95.45b2a6d init=/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-

16.09.695.45b2a6d/init panic=1 boot.panic_on_fail loglevel=4

initrd /boot/kernels/igw5dn4ipw45jdfkzhfknpbqgzhbzmcn-initrd-initrd



============= Init TPM Front ================
Tpmfront:Error Unable to read device/vtpm/0/backend-id during tpmfront initialization! error = ENOENT
Tpmfront:Info Shutting down tpmfront
close blk: backend=/local/domain/0/backend/vbd/27119/2049 node=device/vbd/2049
close blk: backend=/local/domain/0/backend/vbd/27119/2051 node=device/vbd/2051
close blk: backend=/local/domain/0/backend/vbd/27119/2064 node=device/vbd/2064
[39523724.759323] dmi: Firmware registration failed.
[39523724.820105] mce: Unable to init device /dev/mcelog (rc: -5)

[1;32m<<< NixOS Stage 1 >>>[0m

loading module xen-blkfront...
loading module xen-netfront...
loading module fuse...
loading module dm_mod...
loading module af_packet...
running udev...
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
%Gbringing up network interface eth0...
bringing up network interface lo...
acquiring IP address via DHCP...
udhcpc (v1.24.2) started
Sending discover...
Sending select for 10.43.143.132...
Lease of 10.43.143.132 obtained, lease time 86400
networking is up!
starting device mapper and LVM...
checking /dev/disk/by-label/nixos...
fsck (busybox 1.24.2, )
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
nixos: recovering journal
nixos: clean, 49219/1310720 files, 360671/5242880 blocks
resizing /dev/disk/by-label/nixos...
resize2fs 1.42.13 (17-May-2015)
Please run 'e2fsck -f /dev/disk/by-label/nixos' first.

mounting /dev/disk/by-label/nixos on /...
getting EC2 instance metadata...
activating swap device /dev/xvda3...
mounting /dev/xvdb on /disk0...
checking /dev/xvdb...
fsck (busybox 1.24.2, )
[fsck.ext3 (1) -- /mnt-root/disk0] fsck.ext3 -a /dev/xvdb
/dev/xvdb: recovering journal
/dev/xvdb: clean, 195890/9773056 files, 2530122/39088128 blocks
mounting /dev/xvdb on /disk0...
switch_root: can't execute '/nix/store/8h3n6wvijscskg4lp2a6x3jrxfvfh50r-nixos-system-ghiss-16.09.695.45b2a6d/init': No such file or directory
[39523726.427694] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[39523726.427694] 
[39523726.427713] CPU: 0 PID: 1 Comm: switch_root Not tainted 4.4.23 #1-NixOS
[39523726.427721]  0000000000000000 ffff880067bdfe18 ffffffff812ceb33 ffffffff8171f490
[39523726.427730]  ffff880067bdfea8 ffff880067bdfe98 ffffffff8115a158 ffffffff00000010
[39523726.427739]  ffff880067bdfea8 ffff880067bdfe40 ffffffff8115325e 0000000000000100
[39523726.427748] Call Trace:
[39523726.427761]  [<ffffffff812ceb33>] dump_stack+0x63/0x90
[39523726.427771]  [<ffffffff8115a158>] panic+0xc4/0x1fc
[39523726.427777]  [<ffffffff8115325e>] ? perf_event_exit_task+0xbe/0x350
[39523726.427785]  [<ffffffff81074062>] do_exit+0xae2/0xaf0
[39523726.427791]  [<ffffffff810740f3>] do_group_exit+0x43/0xb0
[39523726.427796]  [<ffffffff81074174>] SyS_exit_group+0x14/0x20
[39523726.427806]  [<ffffffff81500bae>] entry_SYSCALL_64_fastpath+0x12/0x6d
[39523726.427814] Kernel Offset: disabled
```
### Steps to reproduce
1. Provision an EC2 server with 16.03
2. Upgrade to 16.09
3. Reboot

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19412
