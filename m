From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Wed, 18 Jul 2018 10:46:31 +0000
Message-ID: <43473.c405889939@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-405889939
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I tried that patch with .56 on 18.03 2da449ea6, and the `nfs3` and `nfs4` tests seem failing the same way.  (it applies correctly, etc.)
<pre>
...
client1# <<< NixOS Stage 1 >>>
client1#
client1# loading module virtio_balloon...
client1# loading module virtio_console...
client1# loading module virtio_rng...
client1# loading module dm_mod...
client1# [    1.045588] device-mapper: ioctl: 4.37.0-ioctl (2017-09-20) initialised: dm-devel@redhat.com
client1# running udev...
client1# [    1.059339] systemd-udevd[84]: starting version 237
client2: running command: test -e locked
client2: exit status 1
client1# [    1.163723] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
client1# [    1.172654] serio: i8042 KBD port at 0x60,0x64 irq 1
client1# [    1.223771] SCSI subsystem initialized
client1# [    1.228016] serio: i8042 AUX port at 0x60,0x64 irq 12
client1# [    1.243655] rtc_cmos 00:00: RTC can wake from S4
client1# [    1.245460] ACPI: PCI Interrupt Link [LNKC] enabled at IRQ 10
client1# [    1.248226] rtc_cmos 00:00: rtc core: registered rtc_cmos as rtc0
client1# [    1.249286] rtc_cmos 00:00: alarms up to one day, y3k, 114 bytes nvram, hpet irqs
client1# [    1.282994] ACPI: bus type USB registered
client1# [    1.288025] usbcore: registered new interface driver usbfs
client1# [    1.288851] usbcore: registered new interface driver hub
client1# [    1.293668] usbcore: registered new device driver usb
client1# [    1.325410] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
client1# [    1.332076] uhci_hcd: USB Universal Host Controller Interface driver
client1# [    1.345717] ACPI: PCI Interrupt Link [LNKA] enabled at IRQ 10
client1# [    1.350565] scsi host0: ata_piix
client1# [    1.351588] scsi host1: ata_piix
client1# [    1.352111] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc160 irq 14
client1# [    1.359569] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc168 irq 15
client1# [    1.382383] uhci_hcd 0000:00:01.2: UHCI Host Controller
client1# [    1.383350] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
client1# [    1.384588] uhci_hcd 0000:00:01.2: detected 2 ports
client1# [    1.385455] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c080
client1# [    1.386283] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001
client1# [    1.387087] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
client1# [    1.388053] usb usb1: Product: UHCI Host Controller
client1# [    1.388718] usb usb1: Manufacturer: Linux 4.14.56 uhci_hcd
client1# [    1.389479] usb usb1: SerialNumber: 0000:00:01.2
client1# [    1.390874] hub 1-0:1.0: USB hub found
client1# [    1.391333] hub 1-0:1.0: 2 ports detected
client1# [    1.421717] ACPI: PCI Interrupt Link [LNKB] enabled at IRQ 11
client1# [    1.501578] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
client1# [    1.520712] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
client1# [    1.522279] ata2.00: configured for MWDMA2
client1# [    1.523401] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
client1# [    1.570988] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
client1# [    1.572127] cdrom: Uniform CD-ROM driver Revision: 3.20
client1# [    1.599331] random: fast init done
client1# [    1.600105] random: crng init done
client1# [    1.705327] 9pnet: Installing 9P2000 support
client1# [    1.719021] usb 1-1: new full-speed USB device number 2 using uhci_hcd
client1# [    1.824027] tsc: Refined TSC clocksource calibration: 2807.997 MHz
client1# [    1.825214] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2879c38a146, max_idle_ns: 440795318626 ns
client1# [    1.886563] usb 1-1: New USB device found, idVendor=0627, idProduct=0001
client1# [    1.887824] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=5
client1# [    1.889001] usb 1-1: Product: QEMU USB Tablet
client1# [    1.889854] usb 1-1: Manufacturer: QEMU
client1# [    1.890421] usb 1-1: SerialNumber: 42
client1# [    1.908677] hidraw: raw HID events driver (C) Jiri Kosina
client1# [    1.924210] usbcore: registered new interface driver usbhid
client1# [    1.925158] usbhid: USB HID core driver
client1# [    1.926649] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
client1# [    1.928784] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
client1# kbd_mode: KDSKBMODE: Inappropriate ioctl for device
client1# %Gstarting device mapper and LVM...
client1# [    1.946983] clocksource: Switched to clocksource acpi_pm
client1# checking /dev/vda...
client1# fsck (busybox 1.28.1)
client1# [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
client1# /dev/vda: recovering journal
client1# /dev/vda contains a file system with errors, check forced.
client1# /dev/vda: 215/32768 files (0.9% non-contiguous), 10159/131072 blocks
client1# [    2.000867] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
client1# [    2.000867]
client1# [    2.002099] CPU: 0 PID: 1 Comm: init Not tainted 4.14.56 #1-NixOS
client1# [    2.002894] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.11.0-0-g63451fca13-prebuilt.qemu-project.org 04/01/2014
client1# [    2.004795] Call Trace:
client1# [    2.005181]  dump_stack+0x5c/0x85
client1# [    2.005649]  panic+0xd5/0x232
client1# [    2.006057]  do_exit+0xad0/0xad0
client1# [    2.006496]  ? handle_mm_fault+0xaa/0x1e0
client1# [    2.006992]  do_group_exit+0x3a/0xa0
client1# [    2.007462]  SyS_exit_group+0x10/0x10
client1# [    2.007917]  do_syscall_64+0x67/0x120
client1# [    2.008409]  entry_SYSCALL_64_after_hwframe+0x3d/0xa2
client1# [    2.009033] RIP: 0033:0x7f0bc09bc0e8
client1# [    2.009527] RSP: 002b:00007ffe698ebd18 EFLAGS: 00000202 ORIG_RAX: 00000000000000e7
client1# [    2.010470] RAX: ffffffffffffffda RBX: 000000000112f7a0 RCX: 00007f0bc09bc0e8
client1# [    2.011281] RDX: 0000000000000001 RSI: 000000000000003c RDI: 0000000000000001
client1# [    2.012118] RBP: 0000000000000004 R08: 00000000000000e7 R09: ffffffffffffff80
client1# [    2.019450] R10: 0000000000000000 R11: 0000000000000202 R12: 00007ffe698ec0c8
client1# [    2.020694] R13: 00007ffe698ec0c0 R14: 0000000000000000 R15: 0000000000000000
client1# [    2.021976] Kernel Offset: 0x39600000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
client1# [    2.023635] Rebooting in 1 seconds..
client2: running command: test -e locked
client2: exit status 1
client2: running command: test -e locked
client2: exit status 1
vde_switch: EOF data port: Interrupted system call
client2: running command: test -e locked
client2: exit status 1
...
</pre>
