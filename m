From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Sun, 05 May 2019 18:16:50 +0000
Message-ID: <60943.c489450069@nixpkgs.nixlore.dev>
In-Reply-To: <60943@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#issuecomment-489450069
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added all relevant changes from #53120 to this PR.

I don't have the same error with the NixOS tests but a guru medidation from virtualbox in the kvm guest:
```
machine# [   32.548367] GUEST-headless[1188]: [    6.559399] io scheduler noop registered
machine# [   32.558857] GUEST-headless[1188]: [    6.569958] io scheduler deadline registered
machine# [   32.571355] GUEST-headless[1188]: [    6.581486] io scheduler cfq registered (default)
machine# [   32.588894] GUEST-headless[1188]: [    6.595775] pci_hotplug: PCI Hot Plug PCI Core version: 0.5
machine# [   32.606390] GUEST-headless[1188]: [    6.611486] pciehp: PCI Express Hot Plug Controller Driver version: 0.4
machine# [   32.625210] GUEST-headless[1188]: [    6.631288] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine# !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
machine# !!
machine# !!         VCPU0: Guru Meditation -2403 (VERR_TRPM_DONT_PANIC)
machine# !!
machine# !! TRAP=0e ERRCD=0000000000000010 CR2=00000000a082bf60 EIP=a082bf60 Type=0 cbInstr=ff
machine# !! EIP is not in any code known to VMM!
machine# !!
machine# !!
machine# !!
```
which is then followed by tons of hex values. This error is the same as encountered in #53120. I have then found this, which I believe to be about the same bug in VirtualBox: https://forums.virtualbox.org/viewtopic.php?f=6&t=91974. In that case they got an almost identical guru meditation, with VirtualBox using SW virtualization (like these NixOS tests do, that's why they must run a 32-bit guest) which happens when a program opens a serial port (but with windows host and guest). That the last kernel message before our crash is about initializing the serial port suggests this is the same problem.

I have then tried enabling [nested virtualization in KVM](https://www.linux-kvm.org/page/Nested_Guests):
- On my NixOS sytem: `boot.extraModprobeConfig = "options kvm-intel nested=Y";`
- In `nixpkgs/nixos/tests/virtualbox.nix`: added `virtualisation.qemu.options = ["-cpu" "host"];` just below `virtualisation.memorySize = 2048;`.

That actually went surprisingly well, it does seem like VirtualBox is successfully using hardware virtualization within KVM (but I would have to confirm by looking at the VirtualBox machine log). But there is an error with mounting vboxsf in the guest initrd:
```
machine# [   57.708212] GUEST-test1[1388]: [   30.960936] ata29: SATA link down (SStatus 0 SControl 300)
machine# [   58.070847] GUEST-test1[1388]: [   31.328555] ata30: SATA link down (SStatus 0 SControl 300)
machine# [   58.136735] GUEST-test1[1388]: [   31.395590] sd 0:0:0:0: [sda] 204800 512-byte logical blocks: (105 MB/100 MiB)
machine# [   58.182420] GUEST-test1[1388]: [   31.451239] sd 0:0:0:0: [sda] Write Protect is off
machine# [   58.221397] GUEST-test1[1388]: [   31.486002] sd 0:0:0:0: [sda] Mode Sense: 00 3a 00 00
machine# [   58.273606] GUEST-test1[1388]: [   31.523178] sd 0:0:0:0: [sda] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
machine# [   58.315176] GUEST-test1[1388]: [   31.590331]  sda: sda1
machine# [   58.349428] GUEST-test1[1388]: [   31.615236] sd 0:0:0:0: [sda] Attached SCSI disk
machine# [   58.531087] GUEST-test1[1388]: + kbd_mode -u -C /dev/console[   31.796150] stage-1-init: + kbd_mode -u -C /dev/console
machine# [   58.551821] GUEST-test1[1388]:
machine# [   58.575680] GUEST-test1[1388]: %Gkbd_mode: KDSKBMODE: Inappropriate ioctl for device
machine# [   58.611712] GUEST-test1[1388]: + printf '\033%%G'[   31.872347] random: lvm: uninitialized urandom read (4 bytes read)
machine# [   58.630747] GUEST-test1[1388]:
machine# [   58.660727] GUEST-test1[1388]: [   31.918082] stage-1-init: kbd_mode: KDSKBMODE: Inappropriate ioctl for device
machine# [   58.683391] GUEST-test1[1388]: + loadkmap
machine# [   58.701572] GUEST-test1[1388]: + echo 'starting device mapper and LVM...'
machine# [   58.713662] GUEST-test1[1388]: starting device mapper and LVM...
machine# [   58.731231] GUEST-test1[1388]: + lvm vgchange -ay
machine# [   58.751559] GUEST-test1[1388]: [   32.020318] stage-1-init: + printf '\033%%G'
machine# [   58.783469] GUEST-test1[1388]: [   32.053469] stage-1-init: + loadkmap
machine# [   58.825016] GUEST-test1[1388]: [   32.084754] stage-1-init: + echo 'starting device mapper and LVM...'
machine# [   58.867346] GUEST-test1[1388]: [   32.128324] stage-1-init: starting device mapper and LVM...
machine# [   58.903963] GUEST-test1[1388]: [   32.170289] stage-1-init: + lvm vgchange -ay
machine# [   58.939453] GUEST-test1[1388]: + test -n [   32.211719] stage-1-init: + test -n
machine# [   58.958317] GUEST-test1[1388]:
machine# [   58.977025] GUEST-test1[1388]: + test -e /sys/power/resume -a -e /sys/power/disk
machine# [   58.987728] GUEST-test1[1388]: + test -n
machine# [   58.994578] GUEST-test1[1388]: + test -n
machine# [   59.027920] GUEST-test1[1388]: [   32.281629] stage-1-init: + test -e /sys/power/resume -a -e /sys/power/disk
machine# [   59.082373] GUEST-test1[1388]: + mkdir -p /mnt-root[   32.340608] vboxsf: No mount data. Is mount.vboxsf installed (typically in /sbin)?
machine# [   59.126313] GUEST-test1[1388]: [   32.395357] vbsf_read_super_aux err=-22
machine# [   59.144763] GUEST-test1[1388]:
machine# [   59.150752] GUEST-test1[1388]: + exec
machine# [   59.159521] GUEST-test1[1388]: + read -u 3 mountPoint
machine# [   59.168249] GUEST-test1[1388]: + read -u 3 device
machine# [   59.175655] GUEST-test1[1388]: + read -u 3 fsType
machine# [   59.184951] GUEST-test1[1388]: + read -u 3 options
machine# [   59.199342] GUEST-test1[1388]: [   32.472041] stage-1-init: + test -n
machine# [   59.220147] GUEST-test1[1388]: + pseudoDevice=
machine# [   59.228767] GUEST-test1[1388]: + pseudoDevice=1
machine# [   59.235017] GUEST-test1[1388]: + test -z 1
machine# [   59.253576] GUEST-test1[1388]: + udevadm settle[   32.526592] stage-1-init: + test -n
machine# [   59.269318] GUEST-test1[1388]:
machine# [   59.274870] GUEST-test1[1388]: + '[' -n  ]
machine# [   59.316404] GUEST-test1[1388]: + mountFS vboxshare / defaults vboxsf[   32.574887] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
machine# [   59.323288] GUEST-test1[1388]: [   32.574887]
machine# [   59.384964] GUEST-test1[1388]: [   32.643752] CPU: 0 PID: 1 Comm: init Tainted: G           O    4.9.171 #1-NixOS
machine# [   59.652395] GUEST-test1[1388]: [   32.902316] Hardware name: innotek GmbH VirtualBox/VirtualBox, BIOS VirtualBox 12/01/2006
machine# [   59.748346] GUEST-test1[1388]: [   32.966723]  edcc3f04 de8c85cc edcd8000 decb4e60 edcc3f1c de7599c5 decb4e60 edcd8000
machine# [   59.837885] GUEST-test1[1388]: [   33.048874]  decb4e60 edd03ce4 edcc3f60 de667e68 dec013c8 00000100 00000000 00000000
machine# [   59.914608] GUEST-test1[1388]: [   33.136403]  00000249 edcd843c 01000000 edfcc040 de66822f 00000003 edcc3f4c edcc3f4c
machine# [   59.939345] GUEST-test1[1388]: [   33.215372] Call Trace:
machine# [   59.971934] GUEST-test1[1388]: [   33.241521]  [<de8c85cc>] dump_stack+0x58/0x7c
machine# [   60.005227] GUEST-test1[1388]: [   33.275323]  [<de7599c5>] panic+0x94/0x1d1
machine# [   60.040485] GUEST-test1[1388]: [   33.307803]  [<de667e68>] do_exit+0xa38/0xa40
machine# [   60.075254] GUEST-test1[1388]: [   33.341565]  [<de66822f>] ? SyS_waitpid+0x6f/0xe0
machine# [   60.110461] GUEST-test1[1388]: [   33.376187]  [<de667ee7>] do_group_exit+0x37/0x90
machine# [   60.152886] GUEST-test1[1388]: [   33.416403]  [<de665df0>] ? task_stopped_code+0x60/0x60
machine# [   60.196942] GUEST-test1[1388]: [   33.458489]  [<de667f56>] SyS_exit_group+0x16/0x20
machine# [   60.235829] GUEST-test1[1388]: [   33.500336]  [<de6037a9>] do_fast_syscall_32+0x99/0x170
machine# [   60.273837] GUEST-test1[1388]: [   33.539722]  [<deb13902>] sysenter_past_esp+0x47/0x75
machine# [   60.322656] GUEST-test1[1388]: [   33.576092] Kernel Offset: 0x1d600000 from 0xc1000000 (relocation range: 0xc0000000-0xf07effff)
machine# [   60.363095] GUEST-test1[1388]: [   33.634888] Rebooting in 1 seconds..
machine# [   61.413719] GUEST-test1[1388]: [   34.685497] ACPI MEMORY or I/O RESET_REG.
```
This needs to be debugged, I think it's just a regression due to the VirtualBox update. If this works out then at least the tests will work with some manual intervention (enabling nested KVM on Hydra builders is probably not a smart idea because the feature is experimental).
