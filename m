From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Concerning warning log related to networking.interfaces.<name?>.tempAddress
Date: Thu, 10 Sep 2020 10:31:07 +0000
Message-ID: <86764.c690141857@nixpkgs.nixlore.dev>
In-Reply-To: <86764@nixpkgs.nixlore.dev>
References: <86764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86764#issuecomment-690141857
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interfaces are renamed according to the logs:
- `igb 0000:01:00.0 eno1: renamed from eth0`
- `igb 0000:02:00.0 eno2: renamed from eth1`

```log
[root@myhostname:~]# journalctl SYSLOG_IDENTIFIER=kernel SYSLOG_IDENTIFIER=systemd-udevd -o short-precise -S 07:50:58.322667
-- Logs begin at Tue 2020-08-25 09:27:43 UTC, end at Thu 2020-09-10 10:16:18 UTC. --
Sep 10 07:50:58.322667 myhostname systemd-udevd[994]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Sep 10 07:50:58.338094 myhostname kernel: pps pps0: new PPS source ptp0
Sep 10 07:50:58.338416 myhostname kernel: igb 0000:01:00.0: added PHC on eth0
Sep 10 07:50:58.338729 myhostname kernel: igb 0000:01:00.0: Intel(R) Gigabit Ethernet Network Connection
Sep 10 07:50:58.339025 myhostname kernel: igb 0000:01:00.0: eth0: (PCIe:2.5Gb/s:Width x1) ac:1f:6b:**:**:*2
Sep 10 07:50:58.339320 myhostname kernel: igb 0000:01:00.0: eth0: PBA No: 012700-000
Sep 10 07:50:58.339613 myhostname kernel: igb 0000:01:00.0: Using MSI-X interrupts. 4 rx queue(s), 4 tx queue(s)
Sep 10 07:50:58.385474 myhostname kernel: Adding 16777212k swap on /dev/zd0.  Priority:-2 extents:1 across:16777212k SSFS
Sep 10 07:50:58.387057 myhostname kernel: pps pps1: new PPS source ptp1
Sep 10 07:50:58.387332 myhostname kernel: igb 0000:02:00.0: added PHC on eth1
Sep 10 07:50:58.387643 myhostname kernel: igb 0000:02:00.0: Intel(R) Gigabit Ethernet Network Connection
Sep 10 07:50:58.387934 myhostname kernel: igb 0000:02:00.0: eth1: (PCIe:2.5Gb/s:Width x1) ac:1f:6b:**:**:*3
Sep 10 07:50:58.388234 myhostname kernel: igb 0000:02:00.0: eth1: PBA No: 012700-000
Sep 10 07:50:58.388534 myhostname kernel: igb 0000:02:00.0: Using MSI-X interrupts. 4 rx queue(s), 4 tx queue(s)
Sep 10 07:50:58.431596 myhostname kernel: dw-apb-uart.2: ttyS2 at MMIO 0x9141b000 (irq = 20, base_baud = 7500000) is a 16550A
Sep 10 07:50:58.483008 myhostname kernel: urandom_read: 3 callbacks suppressed
Sep 10 07:50:58.483060 myhostname kernel: random: rngd: uninitialized urandom read (16 bytes read)
Sep 10 07:50:58.489276 myhostname systemd-udevd[994]: Using default interface naming scheme 'v243'.
Sep 10 07:50:58.491201 myhostname kernel: igb 0000:01:00.0 eno1: renamed from eth0
Sep 10 07:50:58.490472 myhostname systemd-udevd[994]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Sep 10 07:50:58.493022 myhostname kernel: iTCO_wdt: Intel TCO WatchDog Timer Driver v1.11
Sep 10 07:50:58.493073 myhostname kernel: iTCO_wdt: Found a Intel PCH TCO device (Version=6, TCOBASE=0x0400)
Sep 10 07:50:58.493107 myhostname kernel: iTCO_wdt: initialized. heartbeat=30 sec (nowayout=0)
Sep 10 07:50:58.498628 myhostname systemd-udevd[993]: Using default interface naming scheme 'v243'.
Sep 10 07:50:58.504470 myhostname kernel: input: HID 0557:2419 as /devices/pci0000:00/0000:00:14.0/usb1/1-14/1-14.1/1-14.1:1.0/0003:0557:2419.0001/input/input2
Sep 10 07:50:58.506662 myhostname systemd-udevd[993]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Sep 10 07:50:58.510008 myhostname kernel: igb 0000:02:00.0 eno2: renamed from eth1
Sep 10 07:50:58.518009 myhostname kernel: checking generic (90000000 300000) vs hw (90000000 1000000)
Sep 10 07:50:58.518098 myhostname kernel: fb0: switching to astdrmfb from EFI VGA
Sep 10 07:50:58.520009 myhostname kernel: Console: switching to colour dummy device 80x25
Sep 10 07:50:58.520056 myhostname kernel: [drm] P2A bridge disabled, using default configuration
Sep 10 07:50:58.520084 myhostname kernel: [drm] AST 2500 detected
Sep 10 07:50:58.520109 myhostname kernel: [drm] Analog VGA only
Sep 10 07:50:58.520310 myhostname kernel: [drm] dram MCLK=800 Mhz type=1 bus_width=16 size=01000000
Sep 10 07:50:58.520061 myhostname systemd-udevd[994]: eth0: Process '/nix/store/hrpvwkjz04s9i4nmli843hyw9z4pwhww-bash-4.4-p23/bin/sh -c 'echo 2 > /proc/sys/net/ipv6/conf/eth0/use_tempaddr'' failed with exit code 1.
Sep 10 07:50:58.523512 myhostname kernel: [TTM] Zone  kernel: Available graphics memory: 8150938 KiB
Sep 10 07:50:58.523642 myhostname kernel: [TTM] Zone   dma32: Available graphics memory: 2097152 KiB
Sep 10 07:50:58.523668 myhostname kernel: [TTM] Initializing pool allocator
Sep 10 07:50:58.523700 myhostname kernel: [TTM] Initializing DMA pool allocator
Sep 10 07:50:58.525008 myhostname kernel: random: crng init done
Sep 10 07:50:58.543011 myhostname kernel: intel_rapl_common: Found RAPL domain package
Sep 10 07:50:58.543076 myhostname kernel: intel_rapl_common: Found RAPL domain core
Sep 10 07:50:58.543367 myhostname kernel: intel_rapl_common: Found RAPL domain dram
Sep 10 07:50:58.552832 myhostname systemd-udevd[978]: Using default interface naming scheme 'v243'.
Sep 10 07:50:58.554517 myhostname kernel: fbcon: astdrmfb (fb0) is primary device
Sep 10 07:50:58.557364 myhostname kernel: hid-generic 0003:0557:2419.0001: input,hidraw0: USB HID v1.00 Keyboard [HID 0557:2419] on usb-0000:00:14.0-14.1/input0
Sep 10 07:50:58.563007 myhostname kernel: input: HID 0557:2419 as /devices/pci0000:00/0000:00:14.0/usb1/1-14/1-14.1/1-14.1:1.1/0003:0557:2419.0002/input/input3
Sep 10 07:50:58.563061 myhostname kernel: hid-generic 0003:0557:2419.0002: input,hidraw1: USB HID v1.00 Mouse [HID 0557:2419] on usb-0000:00:14.0-14.1/input1
Sep 10 07:50:58.572008 myhostname kernel: Console: switching to colour frame buffer device 128x48
Sep 10 07:50:58.581011 myhostname kernel: ast 0000:05:00.0: fb0: astdrmfb frame buffer device
Sep 10 07:50:58.583068 myhostname systemd-udevd[993]: eth1: Process '/nix/store/hrpvwkjz04s9i4nmli843hyw9z4pwhww-bash-4.4-p23/bin/sh -c 'echo 2 > /proc/sys/net/ipv6/conf/eth1/use_tempaddr'' failed with exit code 1.
Sep 10 07:50:58.596009 myhostname kernel: [drm] Initialized ast 0.1.0 20120228 for 0000:05:00.0 on minor 0
Sep 10 07:50:58.612009 myhostname kernel: mousedev: PS/2 mouse device common for all mice
Sep 10 07:50:58.977012 myhostname kernel: Ethernet Channel Bonding Driver: v3.7.1 (April 27, 2011)
Sep 10 07:50:58.979607 myhostname systemd-udevd[978]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Sep 10 07:50:59.042025 myhostname kernel: bond0: (slave eno2): Enslaving as a backup interface with a down link
Sep 10 07:50:59.042087 myhostname kernel: kauditd_printk_skb: 18 callbacks suppressed
Sep 10 07:50:59.042127 myhostname kernel: audit: type=1305 audit(1599724259.039:29): op=set audit_enabled=0 old=1 auid=4294967295 ses=4294967295 subj=kernel res=1
Sep 10 07:50:59.068514 myhostname kernel: bond0: (slave eno1): Enslaving as a backup interface with a down link
Sep 10 07:50:59.081006 myhostname kernel: NET: Registered protocol family 17
Sep 10 07:51:01.898011 myhostname kernel: igb 0000:02:00.0 eno2: igb: eno2 NIC Link is Up 1000 Mbps Full Duplex, Flow Control: RX
Sep 10 07:51:01.932009 myhostname kernel: igb 0000:01:00.0 eno1: igb: eno1 NIC Link is Up 1000 Mbps Full Duplex, Flow Control: RX
Sep 10 07:51:02.016800 myhostname kernel: bond0: (slave eno2): link status definitely up, 1000 Mbps full duplex
Sep 10 07:51:02.016871 myhostname kernel: bond0: (slave eno2): making interface the new active one
Sep 10 07:51:02.016903 myhostname kernel: bond0: active interface up!
Sep 10 07:51:02.016940 myhostname kernel: IPv6: ADDRCONF(NETDEV_CHANGE): bond0: link becomes ready
Sep 10 07:51:02.121011 myhostname kernel: bond0: (slave eno1): link status definitely up, 1000 Mbps full duplex
```

I do not know much about udev, maybe the udev [rule](https://github.com/NixOS/nixpkgs/blob/a448d9156b54cb5970725c5b9bc17f93667b4cac/nixos/modules/tasks/network-interfaces.nix#L1169) is triggered as soon as the network interface is detected and by the time the `RUN` command is executed, the kernel has already renamed the interface.
