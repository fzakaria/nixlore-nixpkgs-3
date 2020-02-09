From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 20:59:47 +0000
Message-ID: <79416.c583892631@nixpkgs.nixlore.dev>
In-Reply-To: <79416@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#issuecomment-583892631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still something wrong with the installed test run in VM. I had it running for over ten hours but it remained stuck. I would expect it to timeout after 3600 seconds as specified at least.
```
building '/nix/store/db0ca6w62yzdldvw1x8qg0420x5h00ff-vm-test-run-flatpak-1.6.1.drv'...
starting VDE switch for network 1
running the VM test script
machine: waiting for the X11 server
machine: waiting for the VM to finish booting
machine: starting vm
machine # Formatting '/build/vm-state-machine/machine.qcow2', fmt=qcow2 size=1073741824 cluster_size=65536 lazy_refcounts=off refcount_bits=16
machine: QEMU running (pid 9)
machine # cSeaBIOS (version rel-1.12.0-59-gc9ba5276e321-prebuilt.qemu.org)
machine #
machine #
machine # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+7FE90490+7FDF0490 CA00
machine # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
machine #
machine #
machine #
machine #
machine # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 7FE90490 7FDF0490 CB00
machine # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
machine #
machine #
machine # Booting from ROM...
machine # Probing EDD (edd=off to disable)... ock[    0.000000] Linux version 4.19.100 (nixbld@localhost) (gcc version 9.2.0 (GCC)) #1-NixOS SMP Wed Jan 29 15:43:27 UTC 2020
machine # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/aahx1srxj5rpq34iqrx82x88nskzblm5-nixos-system-machine-20.03.git.fcb4dba/init regInfo=/nix/store/kfvwv79xrzn0gf8lkxbx5xb4rnk22nhw-closure-info/registration console=ttyS0
machine # [    0.000000] x86/fpu: x87 FPU will use FXSAVE
machine # [    0.000000] BIOS-provided physical RAM map:
machine # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
machine # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000007fedafff] usable
machine # [    0.000000] BIOS-e820: [mem 0x000000007fedb000-0x000000007fefffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
machine # [    0.000000] NX (Execute Disable) protection: active
machine # [    0.000000] SMBIOS 2.8 present.
machine # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.12.0-59-gc9ba5276e321-prebuilt.qemu.org 04/01/2014
machine # [    0.000000] Hypervisor detected: KVM
machine # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
machine # [    0.000000] kvm-clock: cpu 0, msr 35d62001, primary cpu clock
machine # [    0.000000] kvm-clock: using sched offset of 811968751 cycles
machine # [    0.000005] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
machine # [    0.000009] tsc: Detected 2394.456 MHz processor
machine # [    0.001770] last_pfn = 0x7fedb max_arch_pfn = 0x400000000
machine # [    0.001823] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WC  UC- UC
machine # [    0.010928] found SMP MP-table at [mem 0x000f5a60-0x000f5a6f]
machine # [    0.011173] Scanning 1 areas for low memory corruption
machine # [    0.011347] RAMDISK: [mem 0x7f53b000-0x7fecffff]
machine # [    0.011373] ACPI: Early table checksum verification disabled
machine # [    0.011458] ACPI: RSDP 0x00000000000F5880 000014 (v00 BOCHS )
machine # [    0.011468] ACPI: RSDT 0x000000007FEE156F 000030 (v01 BOCHS  BXPCRSDT 00000001 BXPC 00000001)
machine # [    0.011483] ACPI: FACP 0x000000007FEE144B 000074 (v01 BOCHS  BXPCFACP 00000001 BXPC 00000001)
machine # [    0.011491] ACPI: DSDT 0x000000007FEE0040 00140B (v01 BOCHS  BXPCDSDT 00000001 BXPC 00000001)
machine # [    0.011496] ACPI: FACS 0x000000007FEE0000 000040
machine # [    0.011501] ACPI: APIC 0x000000007FEE14BF 000078 (v01 BOCHS  BXPCAPIC 00000001 BXPC 00000001)
machine # [    0.011506] ACPI: HPET 0x000000007FEE1537 000038 (v01 BOCHS  BXPCHPET 00000001 BXPC 00000001)
machine # [    0.011944] No NUMA configuration found
machine # [    0.011946] Faking a node at [mem 0x0000000000000000-0x000000007fedafff]
machine # [    0.011954] NODE_DATA(0) allocated [mem 0x7fed7000-0x7fedafff]
machine # [    0.012848] Zone ranges:
machine # [    0.012851]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
machine # [    0.012852]   DMA32    [mem 0x0000000001000000-0x000000007fedafff]
machine # [    0.012853]   Normal   empty
machine # [    0.012854] Movable zone start for each node
machine # [    0.012855] Early memory node ranges
machine # [    0.012856]   node   0: [mem 0x0000000000001000-0x000000000009efff]
machine # [    0.012857]   node   0: [mem 0x0000000000100000-0x000000007fedafff]
machine # [    0.013764] Reserved but unavailable: 98 pages
machine # [    0.013767] Initmem setup node 0 [mem 0x0000000000001000-0x000000007fedafff]
machine # [    0.069779] ACPI: PM-Timer IO Port: 0x608
machine # [    0.069794] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
machine # [    0.069838] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
machine # [    0.069841] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
machine # [    0.069843] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
machine # [    0.069844] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
machine # [    0.069848] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
machine # [    0.069849] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
machine # [    0.069854] Using ACPI (MADT) for SMP configuration information
machine # [    0.069856] ACPI: HPET id: 0x8086a201 base: 0xfed00000
machine # [    0.069865] smpboot: Allowing 1 CPUs, 0 hotplug CPUs
machine # [    0.069879] PM: Registered nosave memory: [mem 0x00000000-0x00000fff]
machine # [    0.069881] PM: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
machine # [    0.069881] PM: Registered nosave memory: [mem 0x000a0000-0x000effff]
machine # [    0.069882] PM: Registered nosave memory: [mem 0x000f0000-0x000fffff]
machine # [    0.069884] [mem 0x7ff00000-0xfeffbfff] available for PCI devices
machine # [    0.069887] Booting paravirtualized kernel on KVM
machine # [    0.069891] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
machine # [    0.154473] random: get_random_bytes called from start_kernel+0x91/0x4d2 with crng_init=0
machine # [    0.154485] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1
machine # [    0.156926] percpu: Embedded 44 pages/cpu s142424 r8192 d29608 u2097152
machine # [    0.156964] KVM setup async PF for cpu 0
machine # [    0.156969] kvm-stealtime: cpu 0, msr 7d016180
machine # [    0.156975] Built 1 zonelists, mobility grouping on.  Total pages: 515688
machine # [    0.156976] Policy zone: DMA32
machine # [    0.156980] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/aahx1srxj5rpq34iqrx82x88nskzblm5-nixos-system-machine-20.03.git.fcb4dba/init regInfo=/nix/store/kfvwv79xrzn0gf8lkxbx5xb4rnk22nhw-closure-info/registration console=ttyS0
machine # [    0.162285] Memory: 2031364K/2095588K available (10252K kernel code, 1140K rwdata, 1904K rodata, 1448K init, 752K bss, 64224K reserved, 0K cma-reserved)
machine # [    0.165525] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
machine # [    0.165533] Kernel/User page tables isolation: enabled
machine # [    0.165568] ftrace: allocating 28684 entries in 113 pages
machine # [    0.181476] rcu: Hierarchical RCU implementation.
machine # [    0.181478] rcu:   RCU event tracing is enabled.
machine # [    0.181480] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
machine # [    0.181481] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
machine # [    0.183498] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
machine # [    0.192587] Console: colour VGA+ 80x25
machine # [    0.269196] console [ttyS0] enabled
machine # [    0.269670] ACPI: Core revision 20180810
machine # [    0.270754] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
machine # [    0.272292] APIC: Switch to symmetric I/O mode setup
machine # [    0.273316] x2apic enabled
machine # [    0.274690] Switched APIC routing to physical x2apic.
machine # [    0.277312] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
machine # [    0.278181] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2283c236f90, max_idle_ns: 440795217409 ns
machine # [    0.279685] Calibrating delay loop (skipped) preset value.. 4788.91 BogoMIPS (lpj=2394456)
machine # [    0.280671] pid_max: default: 32768 minimum: 301
machine # [    0.281709] Security Framework initialized
machine # [    0.282670] Yama: becoming mindful.
machine # [    0.283172] AppArmor: AppArmor initialized
machine # [    0.285678] Dentry cache hash table entries: 262144 (order: 9, 2097152 bytes)
machine # [    0.287718] Inode-cache hash table entries: 131072 (order: 8, 1048576 bytes)
machine # [    0.288702] Mount-cache hash table entries: 4096 (order: 3, 32768 bytes)
machine # [    0.289676] Mountpoint-cache hash table entries: 4096 (order: 3, 32768 bytes)
machine # [    0.291241] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
machine # [    0.291679] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
machine # [    0.292682] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
machine # [    0.293678] Spectre V2 : Mitigation: Full generic retpoline
machine # [    0.294670] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
machine # [    0.295670] Speculative Store Bypass: Vulnerable
machine # [    0.296723] MDS: Vulnerable: Clear CPU buffers attempted, no microcode
machine # [    0.309746] Freeing SMP alternatives memory: 24K
machine # [    0.417070] smpboot: CPU0: Intel Common KVM processor (family: 0xf, model: 0x6, stepping: 0x1)
machine # [    0.417801] Performance Events: unsupported Netburst CPU model 6 no PMU driver, software events only.
machine # [    0.418772] rcu: Hierarchical SRCU implementation.
machine # [    0.419996] smp: Bringing up secondary CPUs ...
machine # [    0.420669] smp: Brought up 1 node, 1 CPU
machine # [    0.421256] smpboot: Max logical packages: 1
machine # [    0.421672] smpboot: Total of 1 processors activated (4788.91 BogoMIPS)
machine # [    0.422848] devtmpfs: initialized
machine # [    0.423732] x86/mm: Memory block size: 128MB
machine # [    0.424702] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
machine # [    0.425673] futex hash table entries: 256 (order: 2, 16384 bytes)
machine # [    0.426718] pinctrl core: initialized pinctrl subsystem
machine # [    0.427837] NET: Registered protocol family 16
machine # [    0.428535] audit: initializing netlink subsys (disabled)
machine # [    0.429752] cpuidle: using governor menu
machine # [    0.430538] ACPI: bus type PCI registered
machine # [    0.430671] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
machine # [    0.432676] PCI: Using configuration type 1 for base access
machine # [    0.433713] audit: type=2000 audit(1581239076.734:1): state=initialized audit_enabled=0 res=1
machine # [    0.436367] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages
machine # [    0.438204] ACPI: Added _OSI(Module Device)
machine # [    0.438673] ACPI: Added _OSI(Processor Device)
machine # [    0.439676] ACPI: Added _OSI(3.0 _SCP Extensions)
machine # [    0.440674] ACPI: Added _OSI(Processor Aggregator Device)
machine # [    0.441694] ACPI: Added _OSI(Linux-Dell-Video)
machine # [    0.442673] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)
machine # [    0.444444] ACPI: 1 ACPI AML tables successfully acquired and loaded
machine # [    0.446919] ACPI: Interpreter enabled
machine # [    0.447690] ACPI: (supports S0 S3 S4 S5)
machine # [    0.448671] ACPI: Using IOAPIC for interrupt routing
machine # [    0.449751] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
machine # [    0.450835] ACPI: Enabled 2 GPEs in block 00 to 0F
machine # [    0.454955] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
machine # [    0.455684] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI]
machine # [    0.456675] acpi PNP0A03:00: _OSC failed (AE_NOT_FOUND); disabling ASPM
machine # [    0.457676] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended PCI configuration space under this bridge.
machine # [    0.458787] acpiphp: Slot [3] registered
machine # [    0.459350] acpiphp: Slot [4] registered
machine # [    0.459717] acpiphp: Slot [5] registered
machine # [    0.460338] acpiphp: Slot [6] registered
machine # [    0.460727] acpiphp: Slot [7] registered
machine # [    0.461733] acpiphp: Slot [8] registered
machine # [    0.462719] acpiphp: Slot [9] registered
machine # [    0.463332] acpiphp: Slot [10] registered
machine # [    0.463727] acpiphp: Slot [11] registered
machine # [    0.464374] acpiphp: Slot [12] registered
machine # [    0.464779] acpiphp: Slot [13] registered
machine # [    0.466858] acpiphp: Slot [14] registered
machine # [    0.468091] acpiphp: Slot [15] registered
machine # [    0.469758] acpiphp: Slot [16] registered
machine # [    0.470503] acpiphp: Slot [17] registered
machine # [    0.470740] acpiphp: Slot [18] registered
machine # [    0.471761] acpiphp: Slot [19] registered
machine # [    0.472747] acpiphp: Slot [20] registered
machine # [    0.473894] acpiphp: Slot [21] registered
machine # [    0.474786] acpiphp: Slot [22] registered
machine # [    0.475750] acpiphp: Slot [23] registered
machine # [    0.477790] acpiphp: Slot [24] registered
machine # [    0.478912] acpiphp: Slot [25] registered
machine # [    0.480763] acpiphp: Slot [26] registered
machine # [    0.481770] acpiphp: Slot [27] registered
machine # [    0.483585] acpiphp: Slot [28] registered
machine # [    0.483729] acpiphp: Slot [29] registered
machine # [    0.484727] acpiphp: Slot [30] registered
machine # [    0.485726] acpiphp: Slot [31] registered
machine # [    0.486689] PCI host bridge to bus 0000:00
machine # [    0.487673] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
machine # [    0.488673] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
machine # [    0.489684] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
machine # [    0.490687] pci_bus 0000:00: root bus resource [mem 0x7ff00000-0xfebfffff window]
machine # [    0.491692] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
machine # [    0.492681] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    0.507725] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7]
machine # [    0.508685] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6]
machine # [    0.509672] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177]
machine # [    0.510672] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376]
machine # [    0.519704] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
machine # [    0.521683] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
machine # [    0.652618] ACPI: PCI Interrupt Link [LNKA] (IRQs 5 *10 11)
machine # [    0.652855] ACPI: PCI Interrupt Link [LNKB] (IRQs 5 *10 11)
machine # [    0.653867] ACPI: PCI Interrupt Link [LNKC] (IRQs 5 10 *11)
machine # [    0.654861] ACPI: PCI Interrupt Link [LNKD] (IRQs 5 10 *11)
machine # [    0.656696] ACPI: PCI Interrupt Link [LNKS] (IRQs *9)
machine # [    0.657897] pci 0000:00:02.0: vgaarb: setting as boot VGA device
machine # [    0.658666] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
machine # [    0.658673] pci 0000:00:02.0: vgaarb: bridge control possible
machine # [    0.659345] vgaarb: loaded
machine # [    0.659869] PCI: Using ACPI for IRQ routing
machine # [    0.661262] NetLabel: Initializing
machine # [    0.661671] NetLabel:  domain hash size = 128
machine # [    0.662669] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
machine # [    0.663700] NetLabel:  unlabeled traffic allowed by default
machine # [    0.664838] HPET: 3 timers in total, 0 timers will be used for per-cpu timer
machine # [    0.665704] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
machine # [    0.666670] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
machine # [    0.670787] clocksource: Switched to clocksource kvm-clock
machine # [    0.693562] VFS: Disk quotas dquot_6.6.0
machine # [    0.694885] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine # [    0.697446] AppArmor: AppArmor Filesystem Enabled
machine # [    0.698794] pnp: PnP ACPI init
machine # [    0.700323] pnp: PnP ACPI: found 6 devices
machine # [    0.707349] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
machine # [    0.709241] NET: Registered protocol family 2
machine # [    0.710361] tcp_listen_portaddr_hash hash table entries: 1024 (order: 2, 16384 bytes)
machine # [    0.711954] TCP established hash table entries: 16384 (order: 5, 131072 bytes)
machine # [    0.713521] TCP bind hash table entries: 16384 (order: 6, 262144 bytes)
machine # [    0.714838] TCP: Hash tables configured (established 16384 bind 16384)
machine # [    0.716164] UDP hash table entries: 1024 (order: 3, 32768 bytes)
machine # [    0.717375] UDP-Lite hash table entries: 1024 (order: 3, 32768 bytes)
machine # [    0.718713] NET: Registered protocol family 1
machine # [    0.719588] NET: Registered protocol family 44
machine # [    0.720504] pci 0000:00:01.0: PIIX3: Enabling Passive Release
machine # [    0.721647] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
machine # [    0.722825] pci 0000:00:01.0: Activating ISA DMA hang workarounds
machine # [    0.745396] PCI Interrupt Link [LNKD] enabled at IRQ 11
machine # [    0.772521] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x6ab took 47307 usecs
machine # [    0.773996] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
machine # [    0.775764] Trying to unpack rootfs image as initramfs...
machine # [    0.972072] Freeing initrd memory: 9812K
machine # [    0.972739] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2283c236f90, max_idle_ns: 440795217409 ns
machine # [    0.974177] Scanning for low memory corruption every 60 seconds
machine # [    0.975445] Initialise system trusted keyrings
machine # [    0.976111] workingset: timestamp_bits=40 max_order=19 bucket_order=0
machine # [    0.977855] zbud: loaded
machine # [    0.978759] Key type asymmetric registered
machine # [    0.979536] Asymmetric key parser 'x509' registered
machine # [    0.980291] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 250)
machine # [    0.981469] io scheduler noop registered
machine # [    0.982019] io scheduler deadline registered
machine # [    0.982653] io scheduler cfq registered (default)
machine # [    0.983292] io scheduler mq-deadline registered
machine # [    0.983919] io scheduler kyber registered
machine # [    0.984804] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    1.009144] 00:05: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
machine # [    1.012049] brd: module loaded
machine # [    1.012738] mce: Using 10 MCE banks
machine # [    1.013404] sched_clock: Marking stable (921667216, 91006775)->(1074358365, -61684374)
machine # [    1.014869] registered taskstats version 1
machine # [    1.015478] Loading compiled-in X.509 certificates
machine # [    1.016305] zswap: loaded using pool lzo/zbud
machine # [    1.017131] AppArmor: AppArmor sha1 policy hashing enabled
machine # [    1.020263] Freeing unused kernel image memory: 1448K
machine # [    1.022733] Write protecting the kernel read-only data: 14336k
machine # [    1.025519] Freeing unused kernel image memory: 2012K
machine # [    1.026537] Freeing unused kernel image memory: 144K
machine # [    1.027330] Run /init as init process
machine #
machine # <<< NixOS Stage 1 >>>
machine #
machine # loading module virtio_balloon...
machine # loading module virtio_console...
machine # loading module virtio_rng...
machine # loading module dm_mod...
machine # [    1.087708] device-mapper: ioctl: 4.39.0-ioctl (2018-04-03) initialised: dm-devel@redhat.com
machine # running udev...
machine # [    1.101251] systemd-udevd[92]: Starting version 243
machine # [    1.104214] systemd-udevd[93]: Network interface NamePolicy= disabled on kernel command line, ignoring.
machine # [    1.108525] systemd-udevd[93]: /nix/store/lpxff9rf09s2wfamlc71i24llwq3qlkl-udev-rules/11-dm-lvm.rules:40 Invalid value for OPTIONS key, ignoring: 'event_timeout=180'
machine # [    1.116718] systemd-udevd[93]: /nix/store/lpxff9rf09s2wfamlc71i24llwq3qlkl-udev-rules/11-dm-lvm.rules:40 The line takes no effect, ignoring.
machine # [    1.178330] rtc_cmos 00:00: RTC can wake from S4
machine # [    1.179676] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
machine # [    1.199849] rtc_cmos 00:00: registered as rtc0
machine # [    1.202422] serio: i8042 KBD port at 0x60,0x64 irq 1
machine # [    1.216317] rtc_cmos 00:00: alarms up to one day, y3k, 114 bytes nvram, hpet irqs
machine # [    1.224980] serio: i8042 AUX port at 0x60,0x64 irq 12
machine # [    1.283316] SCSI subsystem initialized
machine # [    1.304330] ACPI: bus type USB registered
machine # [    1.309580] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
machine # [    1.316891] usbcore: registered new interface driver usbfs
machine # [    1.319706] usbcore: registered new interface driver hub
machine # [    1.322465] PCI Interrupt Link [LNKC] enabled at IRQ 10
machine # [    1.323211] usbcore: registered new device driver usb
machine # [    1.348606] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
machine # [    1.372749] uhci_hcd: USB Universal Host Controller Interface driver
machine # [    1.390696] scsi host0: ata_piix
machine # [    1.397740] scsi host1: ata_piix
machine # [    1.398569] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1c0 irq 14
machine # [    1.399999] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1c8 irq 15
machine # [    1.409476] uhci_hcd 0000:00:01.2: UHCI Host Controller
machine # [    1.410631] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
machine # [    1.412198] random: fast init done
machine # [    1.413221] random: crng init done
machine # [    1.419716] uhci_hcd 0000:00:01.2: detected 2 ports
machine # [    1.420687] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c0c0
machine # [    1.421634] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 4.19
machine # [    1.422839] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
machine # [    1.423867] usb usb1: Product: UHCI Host Controller
machine # [    1.424706] usb usb1: Manufacturer: Linux 4.19.100 uhci_hcd
machine # [    1.425518] usb usb1: SerialNumber: 0000:00:01.2
machine # [    1.431981] hub 1-0:1.0: USB hub found
machine # [    1.432531] hub 1-0:1.0: 2 ports detected
machine # [    1.441291] PCI Interrupt Link [LNKA] enabled at IRQ 10
machine # [    1.460460] PCI Interrupt Link [LNKB] enabled at IRQ 11
machine # [    1.563826] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
machine # [    1.566145] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
machine # [    1.599496] 9pnet: Installing 9P2000 support
machine # [    1.615805] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
machine # [    1.629734] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
machine # [    1.631203] cdrom: Uniform CD-ROM driver Revision: 3.20
machine # [    1.756736] usb 1-1: new full-speed USB device number 2 using uhci_hcd
machine # kbd_mode: KDSKBMODE: Inappropriate ioctl for device
machine # %Gstarting device mapper and LVM...
machine # [    1.879995] clocksource: Switched to clocksource acpi_pm
machine # mke2fs 1.45.4 (23-Sep-2019)
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine # Filesystem UUID: b7a067bf-2bb1-4a31-8d3d-d5707e8fbb77
machine # Superblock backups stored on blocks:
machine #       32768, 98304, 163840, 229376
machine #
machine # Allocating group tables: done
machine # Writing inode tables: done
machine # Creating journal (8192 blocks): [    1.936240] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
machine # [    1.942599] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
machine # [    1.944187] usb 1-1: Product: QEMU USB Tablet
machine # [    1.945150] usb 1-1: Manufacturer: QEMU
machine # [    1.946066] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
machine # done
machine # Writing superblocks and filesystem accounting information: [    1.971229] hidraw: raw HID events driver (C) Jiri Kosina
machine # [    1.986965] usbcore: registered new interface driver usbhid
machine # [    1.988148] usbhid: USB HID core driver
machine # [    1.991148] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
machine # [    1.993502] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
machine # done
machine #
machine # checking /dev/vda...
machine # fsck (busybox 1.31.1)
machine # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
machine # /dev/vda: clean, 11/65536 files, 12955/262144 blocks
machine # mounting /dev/vda on /...
machine # [    2.238741] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null)
machine # mounting store on /nix/.ro-store...
machine # [    2.262844] FS-Cache: Loaded
machine # [    2.270324] 9p: Installing v9fs 9p2000 file system support
machine # [    2.273953] FS-Cache: Netfs '9p' registered for caching
machine # mounting tmpfs on /nix/.rw-store...
machine # mounting shared on /tmp/shared...
machine # mounting xchg on /tmp/xchg...
machine # mounting overlay filesystem on /nix/store...
machine #
machine # <<< NixOS Stage 2 >>>
machine #
machine # [    2.576253] EXT4-fs (vda): re-mounted. Opts: (null)
machine # [    2.578662] booting system configuration /nix/store/aahx1srxj5rpq34iqrx82x88nskzblm5-nixos-system-machine-20.03.git.fcb4dba
machine # running activation script...
machine # setting up /etc...
machine # rmdir: failed to remove '/lib': No such file or directory
machine # rmdir: failed to remove '/lib64': No such file or directory
machine # starting systemd...
machine # [    5.950426] systemd[1]: Inserted module 'autofs4'
machine # [    6.010927] NET: Registered protocol family 10
machine # [    6.011936] Segment Routing with IPv6
machine # [    6.064432] systemd[1]: systemd 243 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid)
machine # [    6.068601] systemd[1]: Detected virtualization kvm.
machine # [    6.069348] systemd[1]: Detected architecture x86-64.
machine # [    6.076310] systemd[1]: Set hostname to <machine>.
machine # [    6.084270] systemd[1]: Initializing machine ID from random generator.
machine # [    6.202528] systemd-fstab-generator[391]: Checking was requested for "store", but it is not a device.
machine # [    6.213168] systemd-fstab-generator[391]: Checking was requested for "shared", but it is not a device.
machine # [    6.217002] systemd-fstab-generator[391]: Checking was requested for "xchg", but it is not a device.
machine # [    6.831868] systemd[1]: cgroup compatibility translation between legacy and unified hierarchy settings activated. See cgroup-compat debug messages for details.
machine # [    6.835737] systemd[1]: Created slice system-getty.slice.
machine # [    6.837449] systemd[1]: Created slice User and Session Slice.
machine # [    6.838797] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    6.840307] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [    7.018714] EXT4-fs (vda): re-mounted. Opts: (null)
machine # [    7.064778] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
machine # [    7.113809] tun: Universal TUN/TAP device driver, 1.6
machine # [    7.162052] loop: module loaded
machine # [    9.025409] audit: type=1130 audit(1581239086.143:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-journald comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine # [    8.947166] systemd-modules-load[403]: Failed to find module 'gcov-proc'
machine # [    8.952303] systemd-modules-load[403]: Inserted module 'bridge'
machine # [    8.957139] systemd-modules-load[403]: Inserted module 'macvlan'
machine # [    8.961915] systemd-modules-load[403]: Inserted module 'tap'
machine # [    8.966176] systemd-modules-load[403]: Inserted module 'tun'
machine # [    8.976531] systemd-modules-load[403]: Inserted module 'loop'
machine # [    8.981497] systemd-modules-load[403]: Inserted module 'snd_pcm_oss'
machine # [    8.992104] systemd-udevd[408]: Network interface NamePolicy= disabled on kernel command line, ignoring.
machine # [    9.093170] systemd-journald[402]: Received client request to flush runtime journal.
machine # [    9.074296] systemd-udevd[408]: /nix/store/90w191wg9if8fai7yld7ycqbgkdcb1v1-udev-rules/11-dm-lvm.rules:40 Invalid value for OPTIONS key, ignoring: 'event_timeout=180'
machine # [    9.080407] systemd-udevd[408]: /nix/store/90w191wg9if8fai7yld7ycqbgkdcb1v1-udev-rules/11-dm-lvm.rules:40 The line takes no effect, ignoring.
machine # [    9.087602] systemd[1]: Starting Flush Journal to Persistent Storage...[    9.181765] audit: type=1130 audit(1581239086.301:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine #
machine # [    9.107141] systemd[1]: Started Flush Journal to Persistent Storage.
machine # [    9.119461] systemd[1]: Starting Create Volatile Files and Directories...
machine # [    9.278663] audit: type=1130 audit(1581239086.397:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-tmpfiles-setup comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine # [    9.194231] systemd[1]: Started Create Volatile Files and Directories.
machine # [    9.200953] systemd[1]: Starting Rebuild Journal Catalog...
machine # [    9.204520] systemd[1]: Starting Update UTMP about System Boot/Shutdown...
machine # [    9.300481] audit: type=1130 audit(1581239086.419:5): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-udevd comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine # [    9.224041] systemd[1]: Started udev Kernel Device Manager.
machine # [    9.359877] audit: type=1127 audit(1581239086.479:6): pid=519 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg=' comm="systemd-update-utmp" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd-update-utmp" hostname=? addr=? terminal=? res=success'
machine # [    9.388691] audit: type=1130 audit(1581239086.508:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-update-utmp comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine # [    9.305559] systemd[1]: Started Update UTMP about System Boot/Shutdown.
machine # [    9.430165] audit: type=1130 audit(1581239086.549:8): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-journal-catalog-update comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine # [    9.346218] systemd[1]: Started Rebuild Journal Catalog.
machine # [    9.349037] systemd[1]: Starting Update is Completed...
machine # [    9.484948] audit: type=1130 audit(1581239086.604:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-update-done comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine # [    9.398608] systemd[1]: Started Update is Completed.
machine # [    9.661938] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
machine # [    9.663565] ACPI: Power Button [PWRF]
machine # [    9.699391] Linux agpgart interface v0.103
machine # [    9.844827] parport_pc 00:04: reported by Plug and Play ACPI
machine # [    9.761143] systemd-udevd[530]: Using default interface naming scheme 'v243'.
machine # [    9.861693] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
machine # [    9.866134] Floppy drive(s): fd0 is 2.88M AMI BIOS
machine # [    9.788294] systemd-udevd[520]: Using default interface naming scheme 'v243'.
machine # [    9.797729] systemd-udevd[530]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
machine # [    9.895091] FDC 0 is a S82078B
machine # [    9.841129] systemd-udevd[520]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
machine # [    9.952578] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
machine # [    9.966655] mtp-probe[539]: checking bus 1, device 2: "/sys/devices/pci0000:00/0000:00:01.2/usb1/1-1"
machine # [    9.969130] mtp-probe[539]: bus: 1, device: 2 was not an MTP device
machine # [   10.016432] systemd[1]: Found device /dev/ttyS0.
machine # [   10.091484] systemd[1]: Found device Virtio network device.
machine # [   10.200240] mousedev: PS/2 mouse device common for all mice
machine # [   10.230545] systemd-udevd[523]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
machine # [   10.236976] systemd[1]: Found device /dev/hvc0.
machine # [   10.473104] [drm] Found bochs VGA, ID 0xb0c0.
machine # [   10.473931] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
machine # [   10.487331] [TTM] Zone  kernel: Available graphics memory: 1022402 kiB
machine # [   10.488536] [TTM] Initializing pool allocator
machine # [   10.494572] [TTM] Initializing DMA pool allocator
machine # [   10.538195] fbcon: bochsdrmfb (fb0) is primary device
machine # [   10.544730] ppdev: user-space parallel port driver
machine # [   10.560107] Console: switching to colour frame buffer device 128x48
machine # [   10.598969] bochs-drm 0000:00:02.0: fb0: bochsdrmfb frame buffer device
machine # [   10.603515] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
machine # [   10.616426] udevadm[419]: systemd-udev-settle.service is deprecated.
machine # [   10.716173] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input4
machine # [   11.114591] audit: type=1130 audit(1581239088.233:10): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=systemd-udev-settle comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine # [   11.029454] systemd[1]: Started udev Wait for Complete Device Initialization.
machine # [   11.032465] systemd[1]: Reached target System Initialization.
machine # [   11.038815] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [   11.045283] systemd[1]: Reached target Timers.
machine # [   11.056892] systemd[1]: Listening on Avahi mDNS/DNS-SD Stack Activation Socket.[   11.158365] audit: type=1130 audit(1581239088.277:11): pid=1 uid=0 auid=4294967295 ses=4294967295 subj==unconfined msg='unit=backdoor comm="systemd" exe="/nix/store/hk0frr3rsw69548gnl3l4sp633vicmaw-systemd-243.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
machine #
machine # [   11.117875] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [   11.122233] systemd[1]: Listening on Nix Daemon Socket.
machine # [   11.153065] systemd[1]: Reached target Sockets.
machine # [   11.175593] systemd[1]: Reached target Basic System.
machine # [   11.188629] systemd[1]: Starting Network Manager Script Dispatcher Service...
machine # connecting to host...
machine # [   11.224240] systemd[1]: Starting Store Sound Card State...
machine # [   11.248593] nscd[572]: 572 monitoring file `/etc/passwd` (1)
machine # [   11.254891] 8xayz5anirbz8j19as0sd21xl8vn3hrx-audit-disable[566]: No rules
machine # [   11.289918] systemd[1]: Starting Kernel Auditing...
machine # [   11.300221] nscd[572]: 572 monitoring directory `/etc` (2)
machine # [   11.305618] systemd[1]: Starting Avahi mDNS/DNS-SD Stack...
machine # [   11.307735] nscd[572]: 572 monitoring file `/etc/group` (3)
machine # [   11.327405] systemd[1]: Started backdoor.service.
machine # [   11.332261] nscd[572]: 572 monitoring directory `/etc` (2)
machine # [   11.340925] systemd[1]: Starting Name Service Cache Daemon...
machine # [   11.343319] nscd[572]: 572 monitoring file `/etc/hosts` (4)
machine # [   11.356377] systemd[1]: Starting resolvconf update...
machine # [   11.366080] nscd[572]: 572 monitoring directory `/etc` (2)
machine # [   11.374251] systemd[1]: Started Store Sound Card State.
machine # [   11.377118] nscd[572]: 572 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory
machine # [   11.383271] systemd[1]: Started Kernel Auditing.
machine # [   11.409921] nscd[572]: 572 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory
machine # [   11.416114] systemd[1]: Started D-Bus System Message Bus.
machine # [   11.421830] nscd[572]: 572 monitoring file `/etc/services` (5)
machine # [   11.440945] nscd[572]: 572 monitoring directory `/etc` (2)
machine # [   11.451000] nscd[572]: 572 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
machine # [   11.461112] nscd[572]: 572 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
machine # [   11.466611] avahi-daemon[567]: Found user 'avahi' (UID 999) and group 'avahi' (GID 999).
machine: connected to guest root shell
machine: (connecting took 12.56 seconds)
(12.91 seconds)
machine # [   11.585627] dbus-daemon[582]: dbus[582]: Unknown username "pulse" in message bus configuration file
machine # sh: cannot set terminal process group (-1): Inappropriate ioctl for device
machine # sh: no job control in this shell
machine # [   11.616885] dbus-daemon[582]: dbus[582]: Unknown username "nm-openconnect" in message bus configuration file
machine # [   11.699377] dbus-daemon[582]: dbus[582]: Unknown group "netdev" in message bus configuration file
machine # [   11.751033] dbus-daemon[582]: dbus[582]: Unknown username "systemd-timesync" in message bus configuration file
machine # [   11.816935] dbus-daemon[582]: dbus[582]: Unknown username "nm-openconnect" in message bus configuration file
machine # [   11.836975] dbus-daemon[582]: dbus[582]: Unknown group "netdev" in message bus configuration file
machine # [   12.104270] avahi-daemon[567]: Successfully dropped root privileges.
machine # [   12.109470] avahi-daemon[567]: avahi-daemon 0.7 starting up.
machine # [   12.114100] avahi-daemon[567]: WARNING: No NSS support for mDNS detected, consider installing nss-mdns!
machine # [   12.143158] systemd[1]: Started Avahi mDNS/DNS-SD Stack.
machine # [   12.147587] avahi-daemon[567]: Failed to read /etc/avahi/services.
machine # [   12.173969] avahi-daemon[567]: Network interface enumeration completed.
machine # [   12.190492] systemd[1]: Started Network Manager Script Dispatcher Service.
machine # [   12.230880] avahi-daemon[567]: Server startup complete. Host name is machine.local. Local service cookie is 806337781.
machine # [   12.246106] systemd[1]: Started Name Service Cache Daemon.
machine # [   12.278375] systemd[1]: Reached target Host and Network Name Lookups.
machine # [   12.308548] systemd[1]: Reached target User and Group Name Lookups.
machine # [   12.323552] avahi-daemon[567]: Joining mDNS multicast group on interface eth1.IPv4 with address 192.168.1.1.
machine # [   12.346643] systemd[1]: Starting Accounts Service...
machine # [   12.374071] avahi-daemon[567]: New relevant interface eth1.IPv4 for mDNS.
machine # [   12.389069] x7rqyzn52dkc3mv53fl71vwkr67fm535-unit-script-network-addresses-eth1-start[630]: adding address 192.168.1.1/24... done
machine # [   12.411919] systemd[1]: Starting Login Service...
machine # [   12.427365] d0ajxrzkl3r3c2nvkyimv7a2vnpsma6d-unit-script-network-link-eth1-start[631]: Configuring link...
machine # [   12.438486] d0ajxrzkl3r3c2nvkyimv7a2vnpsma6d-unit-script-network-link-eth1-start[631]: bringing up interface... done
machine # [   12.462910] systemd[1]: Started resolvconf update.
machine # [   12.475276] systemd[1]: Reached target Network (Pre).
machine # [   12.491601] systemd[1]: Starting Network Manager...
machine # [   12.500620] systemd[1]: Starting Address configuration of eth1...
machine # [   12.525159] systemd[1]: Starting Link configuration of eth1...
machine # [   12.532449] systemd[1]: Started Link configuration of eth1.
machine # [   12.539184] systemd[1]: Reached target All Network Interfaces (deprecated).
machine # [   12.552111] systemd[1]: Started Address configuration of eth1.
machine # [   12.565017] systemd[1]: Starting Networking Setup...
machine # [   12.631894] systemd[1]: Started Network Manager.
machine # [   12.635909] systemd[1]: Starting Network Manager Wait Online...
machine # [   12.726091] dbus-daemon[582]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.7' (uid=0 pid=629 comm="/nix/store/1253ay1rlv715zykswfc9znp8d0ba8r1-networ")
machine # [   12.745422] systemd[1]: Starting Hostname Service...
machine # [   12.809459] dbus-daemon[582]: [system] Activating via systemd: service name='org.freedesktop.PolicyKit1' unit='polkit.service' requested by ':1.8' (uid=0 pid=627 comm="/nix/store/a8n7wzsxh8wmvqq1acl9wcn09fylqzhr-accoun")
machine # [   12.833497] systemd[1]: Starting Authorization Manager...
machine # [   12.961545] systemd[1]: Started Networking Setup.
machine # [   12.964538] systemd[1]: Starting Extra networking commands....
machine # [   12.989138] systemd[1]: Started Extra networking commands..
machine # [   12.999770] systemd[1]: Reached target Network.
machine # [   13.014217] systemd[1]: Starting Permit User Sessions...
machine # [   13.030906] systemd[1]: Started Permit User Sessions.
machine # [   13.040085] systemd[1]: Started Getty on tty1.
machine # [   13.045453] systemd[1]: Reached target Login Prompts.
machine # [   13.080893] polkitd[677]: Started polkitd version 0.116
machine # [   13.372952] polkitd[677]: Loading rules from directory /etc/polkit-1/rules.d
machine # [   13.374584] polkitd[677]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
machine # [   13.431815] polkitd[677]: Finished loading, compiling and executing 7 rules
machine # [   13.442121] dbus-daemon[582]: [system] Successfully activated service 'org.freedesktop.PolicyKit1'
machine # [   13.447322] systemd[1]: Started Authorization Manager.
machine # [   13.458750] polkitd[677]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
machine # [   13.466037] systemd[1]: Started Accounts Service.
machine # [   13.477976] accounts-daemon[627]: started daemon version 0.6.55
machine # [   14.275139] dbus-daemon[582]: [system] Successfully activated service 'org.freedesktop.hostname1'
machine # [   14.278639] systemd[1]: Started Hostname Service.
machine # [   14.339132] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [   14.590135] IPv6: ADDRCONF(NETDEV_UP): eth0: link is not ready
machine # [   14.861547] NET: Registered protocol family 17
machine # [   14.777602] avahi-daemon[567]: Joining mDNS multicast group on interface eth0.IPv4 with address 10.0.2.15.
machine # [   14.779577] avahi-daemon[567]: New relevant interface eth0.IPv4 for mDNS.
machine # [   14.822231] dbus-daemon[582]: [system] Activating via systemd: service name='org.freedesktop.resolve1' unit='dbus-org.freedesktop.resolve1.service' requested by ':1.7' (uid=0 pid=629 comm="/nix/store/1253ay1rlv715zykswfc9znp8d0ba8r1-networ")
machine # [   14.827231] dbus-daemon[582]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.resolve1.service': Unit dbus-org.freedesktop.resolve1.service not found.
machine # [   15.020970] systemd[1]: Stopping Name Service Cache Daemon...
machine # [   15.030344] systemd[1]: nscd.service: Succeeded.
machine # [   15.034889] systemd[1]: Stopped Name Service Cache Daemon.
machine # [   15.046859] systemd[1]: Starting Name Service Cache Daemon...
machine # [   15.066552] nscd[755]: 755 monitoring file `/etc/passwd` (1)
machine # [   15.080185] nscd[755]: 755 monitoring directory `/etc` (2)
machine # [   15.093919] nscd[755]: 755 monitoring file `/etc/group` (3)
machine # [   15.100381] systemd[1]: Started Name Service Cache Daemon.
machine # [   15.109294] nscd[755]: 755 monitoring directory `/etc` (2)
machine # [   15.113711] nscd[755]: 755 monitoring file `/etc/hosts` (4)
machine # [   15.121080] systemd[1]: Started Network Manager Wait Online.
machine # [   15.124170] nscd[755]: 755 monitoring directory `/etc` (2)
machine # [   15.129813] systemd[1]: Reached target Network is Online.
machine # [   15.131287] nscd[755]: 755 monitoring file `/etc/resolv.conf` (5)
machine # [   15.134849] nscd[755]: 755 monitoring directory `/etc` (2)
machine # [   15.140127] nscd[755]: 755 monitoring file `/etc/services` (6)
machine # [   15.141327] nscd[755]: 755 monitoring directory `/etc` (2)
machine # [   15.142471] nscd[755]: 755 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
machine # [   15.149267] nscd[755]: 755 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
machine # [   15.233875] systemd-logind[705]: New seat seat0.
machine # [   15.244932] systemd-logind[705]: Watching system buttons on /dev/input/event2 (Power Button)
machine # [   15.247411] systemd-logind[705]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine # [   15.263528] systemd[1]: Started Login Service.
machine # [   15.273161] systemd[1]: Reached target Multi-User System.
machine # [   15.281825] systemd[1]: Starting X11 Server...
machine # [   15.402805] systemd[1]: Started X11 Server.
machine # [   15.406632] systemd[1]: Reached target Graphical Interface.
machine # [   15.409400] systemd[1]: Startup finished in 5.790s (kernel) + 9.611s (userspace) = 15.402s.
machine # [   18.588972] lightdm[804]: pam_succeed_if(lightdm-autologin:auth): no condition detected; module succeeded
machine # [   18.607822] lightdm[804]: pam_unix(lightdm-autologin:session): session opened for user root by (uid=0)
machine # [   18.631185] systemd[1]: Created slice user-0.slice.
machine # [   18.638980] systemd[1]: Starting User Runtime Directory /run/user/0...
machine # [   18.658235] systemd-logind[705]: New session 1 of user root.
machine # [   18.672889] systemd[1]: Started User Runtime Directory /run/user/0.
machine # [   18.681522] systemd[1]: Starting User Manager for UID 0...
machine # [   18.690166] systemd[809]: pam_unix(systemd-user:session): session opened for user root by (uid=0)
machine # [   19.022416] systemd[809]: Reached target Paths.
machine # [   19.023933] systemd[809]: Reached target Timers.
machine # [   19.033019] systemd[809]: Condition check resulted in Sound System being skipped.
machine # [   19.034593] systemd[809]: Reached target Sockets.
machine # [   19.043803] systemd[809]: Reached target Basic System.
machine # [   19.047364] systemd[1]: Started User Manager for UID 0.
machine # [   19.050501] systemd[1]: Started Session 1 of user root.
machine # [   19.052536] systemd[809]: Reached target Main User Target.
machine # [   19.058037] systemd[809]: Startup finished in 313ms.
machine # [   20.126259] systemd[809]: Reached target Current graphical user session.
(21.59 seconds)
machine: must succeed: env FLATPAK_TESTS_DEBUG=1 OT_TESTS_DEBUG=1 gnome-desktop-testing-runner --timeout 3600 -d '/nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/share' 1>&2
machine # [   20.296819] xsession[822]: dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.systemd1 was not provided by any .service files
machine # Running test: flatpak/test-repo@collections-server-only.wrap.test
machine # ++ skip_without_bwrap
machine # ++ true
machine # ++ return 0
machine # ++ skip_revokefs_without_fuse
machine # ++ '[' x = xyes ']'
machine # ++ echo 1..37
machine # 1..37
machine # ++ setup_repo
machine # ++ REPONAME=test
machine # ++ COLLECTION_ID=org.test.Collection.test
machine # ++ setup_repo_no_add
machine # ++ REPONAME=test
machine # ++ '[' xyes == xyes ']'
machine # ++ COLLECTION_ID=org.test.Collection.test
machine # ++ BRANCH=master
machine # ++ make_runtime test org.test.Collection.test master '--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD'
machine # ++ REPONAME=test
machine # ++ COLLECTION_ID=org.test.Collection.test
machine # ++ BRANCH=master
machine # ++ GPGARGS='--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD'
machine # +++ flatpak --default-arch
machine # ++ RUNTIME_REF=runtime/org.test.Platform/x86_64/master
machine # ++ '[' -f /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/runtime-repo/runtime/org.test.Platform/x86_64/master ']'
machine # ++ RUNTIME_REPO=/tmp/test-flatpak-pdeZsp/runtime-repo
machine # ++ flock -s 200
machine # ++ '[' '!' -d /tmp/test-flatpak-pdeZsp/runtime-repo ']'
machine # +++ dirname /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/test-wrapper.sh
machine # ++ /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/make-test-runtime.sh /tmp/test-flatpak-pdeZsp/runtime-repo org.test.Platform master ''
machine # [   22.023310] systemd[1]: NetworkManager-dispatcher.service: Succeeded.
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # [   34.088788] nscd[755]: 755 checking for monitored file `/etc/netgroup': No such file or directory
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # [   44.315430] systemd[1]: systemd-hostnamed.service: Succeeded.
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # [  105.808884] polkitd[677]: Registered Authentication Agent for unix-process:4773:10563 (system bus name :1.30 [/run/current-system/sw/bin/flatpak build-export --disable-sandbox --runtime /tmp/test-flatpak-pdeZsp/runtime-repo /tmp/tmp.7tw5kvgT8o master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # [  113.849102] polkitd[677]: Unregistered Authentication Agent for unix-process:4773:10563 (system bus name :1.30, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ '[' '!' -d repos/test ']'
machine # ++ '[' xorg.test.Collection.test '!=' x ']'
machine # ++ collection_args=--collection-id=org.test.Collection.test
machine # ++ mkdir -p repos
machine # ++ ostree --repo=repos/test init --mode=archive-z2 --collection-id=org.test.Collection.test
machine # ++ flatpak build-commit-from --disable-fsync --src-repo=/tmp/test-flatpak-pdeZsp/runtime-repo --force --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test runtime/org.test.Platform/x86_64/master
machine # [  114.354851] polkitd[677]: Registered Authentication Agent for unix-process:4782:11417 (system bus name :1.31 [/run/current-system/sw/bin/flatpak build-commit-from --disable-fsync --src-repo=/tmp/test-flatpak-pdeZsp/runtime-repo --force --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test runtime/org.test.Platform/x86_64/master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # 7
machine # 8310 metadata, 3752 content objects imported                                     runtime/org.test.Platform/x86_64/master: 236ca544c3f8d792e55214750ae5af6341c1270f3ea7debb61f03f6d35bc2a6c
machine # [  115.697931] polkitd[677]: Unregistered Authentication Agent for unix-process:4782:11417 (system bus name :1.31, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # +++ dirname /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/test-wrapper.sh
machine # ++ GPGARGS='--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD'
machine # ++ /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/make-test-app.sh repos/test '' master org.test.Collection.test
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # [  116.591137] polkitd[677]: Registered Authentication Agent for unix-process:4873:11643 (system bus name :1.32 [/run/current-system/sw/bin/flatpak build-finish --command=hello.sh /tmp/tmp.wt0cJcSgRe], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  116.812013] polkitd[677]: Unregistered Authentication Agent for unix-process:4873:11643 (system bus name :1.32, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  116.991617] polkitd[677]: Registered Authentication Agent for unix-process:4878:11683 (system bus name :1.33 [/run/current-system/sw/bin/flatpak build-export --disable-sandbox --collection-id=org.test.Collection.test --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test /tmp/tmp.wt0cJcSgRe master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  117.709766] polkitd[677]: Unregistered Authentication Agent for unix-process:4878:11683 (system bus name :1.33, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  118.066768] polkitd[677]: Registered Authentication Agent for unix-process:4933:11791 (system bus name :1.34 [/run/current-system/sw/bin/flatpak build-finish /tmp/tmp.pWzVXBXH9k], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  118.080524] polkitd[677]: Unregistered Authentication Agent for unix-process:4933:11791 (system bus name :1.34, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  118.266275] polkitd[677]: Registered Authentication Agent for unix-process:4938:11812 (system bus name :1.35 [/run/current-system/sw/bin/flatpak build-export --runtime --collection-id=org.test.Collection.test --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test /tmp/tmp.pWzVXBXH9k master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  118.760761] polkitd[677]: Unregistered Authentication Agent for unix-process:4938:11812 (system bus name :1.35, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ update_repo test org.test.Collection.test
machine # ++ REPONAME=test
machine # ++ COLLECTION_ID=org.test.Collection.test
machine # ++ '[' xyes == xyes ']'
machine # ++ collection_args=--collection-id=org.test.Collection.test
machine # ++ flatpak build-update-repo --collection-id=org.test.Collection.test --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test
machine # [  118.945843] polkitd[677]: Registered Authentication Agent for unix-process:4983:11879 (system bus name :1.36 [/run/current-system/sw/bin/flatpak build-update-repo --collection-id=org.test.Collection.test --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # Updating appstream branch
machine # Updating summary
machine # [  119.534032] polkitd[677]: Unregistered Authentication Agent for unix-process:4983:11879 (system bus name :1.36, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ '[' test == test ']'
machine # ++ httpd
machine # ++ COMMAND=web-server.py
machine # ++ DIR=repos
machine # ++ rm -f httpd-pipe
machine # ++ mkfifo httpd-pipe
machine # ++ read
machine # +++ dirname /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/test-wrapper.sh
machine # ++ /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/web-server.py repos
machine # Serving HTTP on port 41803
machine # +++ cat httpd-port
machine # ++ port=41803
machine # ++ '[' x/tmp/test-flatpak-pdeZsp/gpghome/pubring.gpg '!=' x ']'
machine # ++ import_args=--gpg-import=/tmp/test-flatpak-pdeZsp/gpghome/pubring.gpg
machine # ++ '[' xno == xyes ']'
machine # ++ collection_args=
machine # ++ flatpak remote-add --user --gpg-import=/tmp/test-flatpak-pdeZsp/gpghome/pubring.gpg test-repo http://127.0.0.1:41803/test
machine # [  120.862851] polkitd[677]: Registered Authentication Agent for unix-process:5044:12068 (system bus name :1.37 [/run/current-system/sw/bin/flatpak remote-add --user --gpg-import=/tmp/test-flatpak-pdeZsp/gpghome/pubring.gpg test-repo http://127.0.0.1:41803/test], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # [  121.256313] flatpak[5044]: user: Added remote test-repo to http://127.0.0.1:41803/test
machine # 127.0.0.1 - - [09/Feb/2020 09:06:38] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:38] "GET /test/summary HTTP/1.1" 200 -
machine # [  121.412244] polkitd[677]: Unregistered Authentication Agent for unix-process:5044:12068 (system bus name :1.37, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ ostree show --repo=repos/test appstream/x86_64
machine # ++ ostree show --repo=repos/test appstream2/x86_64
machine # ++ gunzip -d
machine # ++ ostree cat --repo=repos/test appstream/x86_64 /appstream.xml.gz
machine # ++ assert_file_has_content appdata.xml '<id>org\.test\.Hello\.desktop</id>'
machine # ++ grep -q -e '<id>org\.test\.Hello\.desktop</id>' appdata.xml
machine # ++ ostree cat --repo=repos/test appstream2/x86_64 /appstream.xml
machine # ++ assert_file_has_content appdata2.xml '<id>org\.test\.Hello\.desktop</id>'
machine # ++ grep -q -e '<id>org\.test\.Hello\.desktop</id>' appdata2.xml
machine # ++ '[' xno == xyes ']'
machine # ++ '[' xyes == xyes ']'
machine # ++ setup_repo_no_add test-no-gpg org.test.Collection.NoGpg
machine # ++ REPONAME=test-no-gpg
machine # ++ '[' xyes == xyes ']'
machine # ++ COLLECTION_ID=org.test.Collection.NoGpg
machine # ++ BRANCH=master
machine # ++ make_runtime test-no-gpg org.test.Collection.NoGpg master '--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD'
machine # ++ REPONAME=test-no-gpg
machine # ++ COLLECTION_ID=org.test.Collection.NoGpg
machine # ++ BRANCH=master
machine # ++ GPGARGS='--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD'
machine # +++ flatpak --default-arch
machine # ++ RUNTIME_REF=runtime/org.test.Platform/x86_64/master
machine # ++ '[' -f /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/runtime-repo/runtime/org.test.Platform/x86_64/master ']'
machine # ++ RUNTIME_REPO=/tmp/test-flatpak-pdeZsp/runtime-repo
machine # ++ flock -s 200
machine # ++ '[' '!' -d /tmp/test-flatpak-pdeZsp/runtime-repo ']'
machine # ++ '[' '!' -d repos/test-no-gpg ']'
machine # ++ '[' xorg.test.Collection.NoGpg '!=' x ']'
machine # ++ collection_args=--collection-id=org.test.Collection.NoGpg
machine # ++ mkdir -p repos
machine # ++ ostree --repo=repos/test-no-gpg init --mode=archive-z2 --collection-id=org.test.Collection.NoGpg
machine # ++ flatpak build-commit-from --disable-fsync --src-repo=/tmp/test-flatpak-pdeZsp/runtime-repo --force --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test-no-gpg runtime/org.test.Platform/x86_64/master
machine # [  123.116588] polkitd[677]: Registered Authentication Agent for unix-process:5144:12295 (system bus name :1.38 [/run/current-system/sw/bin/flatpak build-commit-from --disable-fsync --src-repo=/tmp/test-flatpak-pdeZsp/runtime-repo --force --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test-no-gpg runtime/org.test.Platform/x86_64/master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # 7
machine # 8310 metadata, 3752 content objects imported                                     runtime/org.test.Platform/x86_64/master: d4ac88b41ba4f12d9d110937b576f4c79b82f5def5af8a25780fd269a6201a1b
machine # [  124.256046] polkitd[677]: Unregistered Authentication Agent for unix-process:5144:12295 (system bus name :1.38, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # +++ dirname /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/test-wrapper.sh
machine # ++ GPGARGS='--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD'
machine # ++ /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/make-test-app.sh repos/test-no-gpg '' master org.test.Collection.NoGpg
machine # [  125.096511] polkitd[677]: Registered Authentication Agent for unix-process:5233:12494 (system bus name :1.39 [/run/current-system/sw/bin/flatpak build-finish --command=hello.sh /tmp/tmp.Cyt3Uthe8M], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  125.123080] polkitd[677]: Unregistered Authentication Agent for unix-process:5233:12494 (system bus name :1.39, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  125.300436] polkitd[677]: Registered Authentication Agent for unix-process:5238:12515 (system bus name :1.40 [/run/current-system/sw/bin/flatpak build-export --disable-sandbox --collection-id=org.test.Collection.NoGpg --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test-no-gpg /tmp/tmp.Cyt3Uthe8M master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  125.996830] polkitd[677]: Unregistered Authentication Agent for unix-process:5238:12515 (system bus name :1.40, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # [  126.313209] polkitd[677]: Registered Authentication Agent for unix-process:5293:12615 (system bus name :1.41 [/run/current-system/sw/bin/flatpak build-finish /tmp/tmp.kdJ8lDfR0G], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  126.327516] polkitd[677]: Unregistered Authentication Agent for unix-process:5293:12615 (system bus name :1.41, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  126.531747] polkitd[677]: Registered Authentication Agent for unix-process:5298:12635 (system bus name :1.42 [/run/current-system/sw/bin/flatpak build-export --runtime --collection-id=org.test.Collection.NoGpg --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test-no-gpg /tmp/tmp.kdJ8lDfR0G master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  127.052434] polkitd[677]: Unregistered Authentication Agent for unix-process:5298:12635 (system bus name :1.42, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ update_repo test-no-gpg org.test.Collection.NoGpg
machine # ++ REPONAME=test-no-gpg
machine # ++ COLLECTION_ID=org.test.Collection.NoGpg
machine # ++ '[' xyes == xyes ']'
machine # ++ collection_args=--collection-id=org.test.Collection.NoGpg
machine # ++ flatpak build-update-repo --collection-id=org.test.Collection.NoGpg --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test-no-gpg
machine # [  127.264259] polkitd[677]: Registered Authentication Agent for unix-process:5343:12709 (system bus name :1.43 [/run/current-system/sw/bin/flatpak build-update-repo --collection-id=org.test.Collection.NoGpg --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test-no-gpg], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # Updating appstream branch
machine # Updating summary
machine # [  127.873005] polkitd[677]: Unregistered Authentication Agent for unix-process:5343:12709 (system bus name :1.43, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ '[' test-no-gpg == test ']'
machine # +++ cat httpd-port
machine # ++ port=41803
machine # ++ flatpak remote-add --user --no-gpg-verify test-no-gpg-repo http://127.0.0.1:41803/test-no-gpg
machine # [  128.069493] polkitd[677]: Registered Authentication Agent for unix-process:5399:12791 (system bus name :1.44 [/run/current-system/sw/bin/flatpak remote-add --user --no-gpg-verify test-no-gpg-repo http://127.0.0.1:41803/test-no-gpg], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  128.084237] flatpak[5399]: user: Added remote test-no-gpg-repo to http://127.0.0.1:41803/test-no-gpg
machine # 127.0.0.1 - - [09/Feb/2020 09:06:45] "GET /test-no-gpg/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:45] "GET /test-no-gpg/summary HTTP/1.1" 200 -
machine # [  128.136284] polkitd[677]: Unregistered Authentication Agent for unix-process:5399:12791 (system bus name :1.44, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # +++ pwd
machine # ++ flatpak remote-add --user --no-gpg-verify local-test-no-gpg-repo /tmp/test-tmp-flatpak_test-repo@collections-server-only.wrap.test-CTMAF0/repos/test-no-gpg
machine # [  128.314644] polkitd[677]: Registered Authentication Agent for unix-process:5405:12814 (system bus name :1.45 [/run/current-system/sw/bin/flatpak remote-add --user --no-gpg-verify local-test-no-gpg-repo /tmp/test-tmp-flatpak_test-repo@collections-server-only.wrap.test-CTMAF0/repos/test-no-gpg], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  128.331206] flatpak[5405]: user: Added remote local-test-no-gpg-repo to file:///tmp/test-tmp-flatpak_test-repo@collections-server-only.wrap.test-CTMAF0/repos/test-no-gpg
machine # [  128.390929] polkitd[677]: Unregistered Authentication Agent for unix-process:5405:12814 (system bus name :1.45, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ GPGPUBKEY=/tmp/test-flatpak-pdeZsp/gpghome2/pubring.gpg
machine # ++ GPGARGS='--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC'
machine # ++ setup_repo test-gpg2 org.test.Collection.Gpg2
machine # ++ REPONAME=test-gpg2
machine # ++ COLLECTION_ID=org.test.Collection.Gpg2
machine # ++ setup_repo_no_add test-gpg2 org.test.Collection.Gpg2
machine # ++ REPONAME=test-gpg2
machine # ++ '[' xyes == xyes ']'
machine # ++ COLLECTION_ID=org.test.Collection.Gpg2
machine # ++ BRANCH=master
machine # ++ make_runtime test-gpg2 org.test.Collection.Gpg2 master '--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC'
machine # ++ REPONAME=test-gpg2
machine # ++ COLLECTION_ID=org.test.Collection.Gpg2
machine # ++ BRANCH=master
machine # ++ GPGARGS='--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC'
machine # +++ flatpak --default-arch
machine # ++ RUNTIME_REF=runtime/org.test.Platform/x86_64/master
machine # ++ '[' -f /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/runtime-repo/runtime/org.test.Platform/x86_64/master ']'
machine # ++ RUNTIME_REPO=/tmp/test-flatpak-pdeZsp/runtime-repo
machine # ++ flock -s 200
machine # ++ '[' '!' -d /tmp/test-flatpak-pdeZsp/runtime-repo ']'
machine # ++ '[' '!' -d repos/test-gpg2 ']'
machine # ++ '[' xorg.test.Collection.Gpg2 '!=' x ']'
machine # ++ collection_args=--collection-id=org.test.Collection.Gpg2
machine # ++ mkdir -p repos
machine # ++ ostree --repo=repos/test-gpg2 init --mode=archive-z2 --collection-id=org.test.Collection.Gpg2
machine # ++ flatpak build-commit-from --disable-fsync --src-repo=/tmp/test-flatpak-pdeZsp/runtime-repo --force --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC repos/test-gpg2 runtime/org.test.Platform/x86_64/master
machine # [  128.888279] polkitd[677]: Registered Authentication Agent for unix-process:5423:12872 (system bus name :1.46 [/run/current-system/sw/bin/flatpak build-commit-from --disable-fsync --src-repo=/tmp/test-flatpak-pdeZsp/runtime-repo --force --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC repos/test-gpg2 runtime/org.test.Platform/x86_64/master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # 7
machine # 8310 metadata, 3752 content objects imported                                     runtime/org.test.Platform/x86_64/master: eb1ae9d97d0c513a6b827b62a0579d017eb215ddaad324781821fda876b0c04f
machine # [  130.022466] polkitd[677]: Unregistered Authentication Agent for unix-process:5423:12872 (system bus name :1.46, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # +++ dirname /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/test-wrapper.sh
machine # ++ GPGARGS='--gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC'
machine # ++ /nix/store/b915gf2cvh6p9as7bk5imx077sb2liz6-flatpak-1.6.1-installedTests/libexec/installed-tests/flatpak/make-test-app.sh repos/test-gpg2 '' master org.test.Collection.Gpg2
machine # [  130.876748] polkitd[677]: Registered Authentication Agent for unix-process:5516:13071 (system bus name :1.47 [/run/current-system/sw/bin/flatpak build-finish --command=hello.sh /tmp/tmp.8SKtUb95kI], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  130.906178] polkitd[677]: Unregistered Authentication Agent for unix-process:5516:13071 (system bus name :1.47, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # [  131.111758] polkitd[677]: Registered Authentication Agent for unix-process:5521:13093 (system bus name :1.48 [/run/current-system/sw/bin/flatpak build-export --disable-sandbox --collection-id=org.test.Collection.Gpg2 --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC repos/test-gpg2 /tmp/tmp.8SKtUb95kI master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  131.812265] polkitd[677]: Unregistered Authentication Agent for unix-process:5521:13093 (system bus name :1.48, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  132.110779] polkitd[677]: Registered Authentication Agent for unix-process:5576:13195 (system bus name :1.49 [/run/current-system/sw/bin/flatpak build-finish /tmp/tmp.TNhPziArlt], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  132.123789] polkitd[677]: Unregistered Authentication Agent for unix-process:5576:13195 (system bus name :1.49, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  132.315753] polkitd[677]: Registered Authentication Agent for unix-process:5581:13215 (system bus name :1.50 [/run/current-system/sw/bin/flatpak build-export --runtime --collection-id=org.test.Collection.Gpg2 --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC repos/test-gpg2 /tmp/tmp.TNhPziArlt master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  132.872216] polkitd[677]: Unregistered Authentication Agent for unix-process:5581:13215 (system bus name :1.50, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ update_repo test-gpg2 org.test.Collection.Gpg2
machine # ++ REPONAME=test-gpg2
machine # ++ COLLECTION_ID=org.test.Collection.Gpg2
machine # ++ '[' xyes == xyes ']'
machine # ++ collection_args=--collection-id=org.test.Collection.Gpg2
machine # ++ flatpak build-update-repo --collection-id=org.test.Collection.Gpg2 --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC repos/test-gpg2
machine # [  133.088002] polkitd[677]: Registered Authentication Agent for unix-process:5626:13291 (system bus name :1.51 [/run/current-system/sw/bin/flatpak build-update-repo --collection-id=org.test.Collection.Gpg2 --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome2 --gpg-sign=B2314EFC repos/test-gpg2], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # Updating appstream branch
machine # Updating summary
machine # [  133.692315] polkitd[677]: Unregistered Authentication Agent for unix-process:5626:13291 (system bus name :1.51, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ '[' test-gpg2 == test ']'
machine # +++ cat httpd-port
machine # ++ port=41803
machine # ++ '[' x/tmp/test-flatpak-pdeZsp/gpghome2/pubring.gpg '!=' x ']'
machine # ++ import_args=--gpg-import=/tmp/test-flatpak-pdeZsp/gpghome2/pubring.gpg
machine # ++ '[' xno == xyes ']'
machine # ++ collection_args=
machine # ++ flatpak remote-add --user --gpg-import=/tmp/test-flatpak-pdeZsp/gpghome2/pubring.gpg test-gpg2-repo http://127.0.0.1:41803/test-gpg2
machine # [  133.891933] polkitd[677]: Registered Authentication Agent for unix-process:5682:13373 (system bus name :1.52 [/run/current-system/sw/bin/flatpak remote-add --user --gpg-import=/tmp/test-flatpak-pdeZsp/gpghome2/pubring.gpg test-gpg2-repo http://127.0.0.1:41803/test-gpg2], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  134.201102] flatpak[5682]: user: Added remote test-gpg2-repo to http://127.0.0.1:41803/test-gpg2
machine # 127.0.0.1 - - [09/Feb/2020 09:06:51] "GET /test-gpg2/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:51] "GET /test-gpg2/summary HTTP/1.1" 200 -
machine # [  134.319367] polkitd[677]: Unregistered Authentication Agent for unix-process:5682:13373 (system bus name :1.52, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # +++ cat httpd-port
machine # ++ port=41803
machine # ++ flatpak remote-add --user test-missing-gpg-repo http://127.0.0.1:41803/test
machine # [  134.561782] polkitd[677]: Registered Authentication Agent for unix-process:5723:13436 (system bus name :1.53 [/run/current-system/sw/bin/flatpak remote-add --user test-missing-gpg-repo http://127.0.0.1:41803/test], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  134.579143] flatpak[5723]: user: Added remote test-missing-gpg-repo to http://127.0.0.1:41803/test
machine # 127.0.0.1 - - [09/Feb/2020 09:06:51] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:51] "GET /test/summary HTTP/1.1" 200 -
machine # [  134.740582] polkitd[677]: Unregistered Authentication Agent for unix-process:5723:13436 (system bus name :1.53, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)error: GPG signatures found, but none are in trusted keyring
machine #
machine # +++ cat httpd-port
machine # ++ port=41803
machine # ++ flatpak remote-add --user --gpg-import=/tmp/test-flatpak-pdeZsp/gpghome2/pubring.gpg test-wrong-gpg-repo http://127.0.0.1:41803/test
machine # [  134.938084] polkitd[677]: Registered Authentication Agent for unix-process:5744:13477 (system bus name :1.54 [/run/current-system/sw/bin/flatpak remote-add --user --gpg-import=/tmp/test-flatpak-pdeZsp/gpghome2/pubring.gpg test-wrong-gpg-repo http://127.0.0.1:41803/test], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  135.213424] flatpak[5744]: user: Added remote test-wrong-gpg-repo to http://127.0.0.1:41803/test
machine # 127.0.0.1 - - [09/Feb/2020 09:06:52] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:52] "GET /test/summary HTTP/1.1" 200 -
machine # [  135.312743] polkitd[677]: Unregistered Authentication Agent for unix-process:5744:13477 (system bus name :1.54, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # error: GPG signatures found, but none are in trusted keyring
machine # ++ rm -rf repos/test/refs/heads/appstream2
machine # ++ ostree summary -u --repo=repos/test --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD
machine # ++ flatpak --user --appstream update test-repo
machine # [  135.944515] polkitd[677]: Registered Authentication Agent for unix-process:5817:13577 (system bus name :1.55 [/run/current-system/sw/bin/flatpak --user --appstream update test-repo], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/summary HTTP/1.1" 200 -
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/config HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/b6/6433ec295c826359fedcad8761583fba1b4c4c3b339185330bb9e5e388ce62.commitmeta HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/b6/6433ec295c826359fedcad8761583fba1b4c4c3b339185330bb9e5e388ce62.commit HTTP/1.1" 200 -
machine # [  136.247022] flatpak[5817]: libostree pull from 'test-repo' for appstream/x86_64 complete
machine # security: GPG: summary+commit http: TLS
machine # non-delta: meta: 2 content: 0
machine # transfer: secs: 0 size: 534 bytes
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/config HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/b6/6433ec295c826359fedcad8761583fba1b4c4c3b339185330bb9e5e388ce62.commitmeta HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/6b/14ed6eed2ba2383df74f12774c65c41d0918e2643227298953ac2ca54ccf99.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/44/6a0ef11b7cc167f3b603e585c7eeeeb675faa412d5ec73f62988eb0b6c5488.dirmeta HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/db/e91930336518d216d4ea9663cd1e4a83da24edfee2536eb32ba0bc208d1605.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/b9/708e934c452d9cf1478c57446099b7495115b54f37b30c7d7da5223cb4e842.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/6e/340b9cffb37a989ca544e6bb780a2c78901d3fb33738768511a30617afa01d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/46/3700f1903c0dbc3e48c095ac6de50cf74cdf0e766a3e25308a47f74a2e52a3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/11/d4ea413f24dc4e026497c61d82f62c93e82793137c20936360eb69e33ee858.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/a4/31d7f787e2aa294aa591b213058c16b180d7c48b2dce6992f2c07f358f9094.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/b6/6c30080f2246ad885798a57ea96589e4cdf741ba414ea6c1f9aa7cff050748.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:53] "GET /test/objects/f0/b93db67024251f7f6cd837653124717d5b5851fc520306905102152d3555dd.filez HTTP/1.1" 200 -
machine # [  136.430137] flatpak[5817]: libostree pull from 'test-repo' for appstream/x86_64 complete
machine # security: GPG: summary+commit http: TLS
machine # non-delta: meta: 7 content: 4
machine # transfer: secs: 0 size: 8.8 kB
machine # [  136.491590] flatpak[5817]: user: Pulled appstream/x86_64 from test-repo
machine # [  136.511436] polkitd[677]: Unregistered Authentication Agent for unix-process:5817:13577 (system bus name :1.55, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ assert_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/repo/refs/remotes/test-repo/appstream/x86_64
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/repo/refs/remotes/test-repo/appstream/x86_64
machine # ++ assert_not_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/repo/refs/remotes/test-repo/appstream2/x86_64
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/repo/refs/remotes/test-repo/appstream2/x86_64
machine # ++ assert_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/.timestamp
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/.timestamp
machine # ++ assert_has_symlink /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active
machine # ++ test -L /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active
machine # ++ assert_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active/appstream.xml
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active/appstream.xml
machine # ++ assert_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active/appstream.xml.gz
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active/appstream.xml.gz
machine # ++ echo 'ok update compat appstream'
machine # ok update compat appstream
machine # ++ update_repo
machine # ++ REPONAME=test
machine # ++ COLLECTION_ID=org.test.Collection.test
machine # ++ '[' xyes == xyes ']'
machine # ++ collection_args=--collection-id=org.test.Collection.test
machine # ++ flatpak build-update-repo --collection-id=org.test.Collection.test --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test
machine # [  136.709748] polkitd[677]: Registered Authentication Agent for unix-process:5858:13654 (system bus name :1.56 [/run/current-system/sw/bin/flatpak build-update-repo --collection-id=org.test.Collection.test --gpg-homedir=/tmp/test-flatpak-pdeZsp/gpghome --gpg-sign=7B0961FD repos/test], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # Updating appstream branch
machine # Updating summary
machine # [  137.221048] polkitd[677]: Unregistered Authentication Agent for unix-process:5858:13654 (system bus name :1.56, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ flatpak --user --appstream update test-repo
machine # [  137.421702] polkitd[677]: Registered Authentication Agent for unix-process:5902:13723 (system bus name :1.57 [/run/current-system/sw/bin/flatpak --user --appstream update test-repo], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # 127.0.0.1 - - [09/Feb/2020 09:06:54] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:54] "GET /test/summary HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:54] "GET /test/config HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:54] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:54] "GET /test/objects/1f/578a9a210202f1750edcfd9b29de9b1d0bba3ae28acaba0c9299b7dd3ed36a.commitmeta HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:54] "GET /test/objects/1f/578a9a210202f1750edcfd9b29de9b1d0bba3ae28acaba0c9299b7dd3ed36a.commit HTTP/1.1" 200 -
machine # [  137.777133] flatpak[5902]: libostree pull from 'test-repo' for appstream2/x86_64 complete
machine # security: GPG: summary+commit http: TLS
machine # non-delta: meta: 2 content: 0
machine # transfer: secs: 0 size: 542 bytes
machine # 127.0.0.1 - - [09/Feb/2020 09:06:54] "GET /test/config HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:54] "GET /test/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test/objects/1f/578a9a210202f1750edcfd9b29de9b1d0bba3ae28acaba0c9299b7dd3ed36a.commitmeta HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test/objects/5e/182396d954916ecfe1654deaef1dcaffd4031901e8ee36c118ba940723dcfc.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test/objects/1c/ebf963be162641cc2af01b140a87881d9bc32dd816d6a106d8b6ab6199c3b1.filez HTTP/1.1" 200 -
machine # [  137.943200] flatpak[5902]: libostree pull from 'test-repo' for appstream2/x86_64 complete
machine # security: GPG: summary+commit http: TLS
machine # non-delta: meta: 2 content: 1
machine # transfer: secs: 0 size: 851 bytes
machine # [  137.979743] flatpak[5902]: user: Pulled appstream2/x86_64 from test-repo
machine # [  138.005459] polkitd[677]: Unregistered Authentication Agent for unix-process:5902:13723 (system bus name :1.57, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # ++ assert_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/repo/refs/remotes/test-repo/appstream2/x86_64
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/repo/refs/remotes/test-repo/appstream2/x86_64
machine # ++ assert_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/.timestamp
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/.timestamp
machine # ++ assert_has_symlink /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active
machine # ++ test -L /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active
machine # ++ assert_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active/appstream.xml
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active/appstream.xml
machine # ++ assert_has_file /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active/appstream.xml.gz
machine # ++ test -f /tmp/test-flatpak-pdeZsp/home/share/flatpak/appstream/test-repo/x86_64/active/appstream.xml.gz
machine # ++ echo 'ok update appstream'
machine # ok update appstream
machine # ++ '[' xno '!=' xyes ']'
machine # ++ install_repo test-no-gpg
machine # ++ REPONAME=test-no-gpg
machine # ++ BRANCH=master
machine # ++ flatpak --user install -y test-no-gpg-repo org.test.Platform master
machine # [  138.228265] polkitd[677]: Registered Authentication Agent for unix-process:5943:13804 (system bus name :1.58 [/run/current-system/sw/bin/flatpak --user install -y test-no-gpg-repo org.test.Platform master], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)Looking for matches…
machine #
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/summary.sig HTTP/1.1" 200 -
machine #
machine #
machine #  1.           org.test.Platform       master  i       test-no-gpg-repo        < 23.8 MB
machine #
machine #
machine # Installing…                                                                   127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/config HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/d4/ac88b41ba4f12d9d110937b576f4c79b82f5def5af8a25780fd269a6201a1b.commitmeta HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/d4/ac88b41ba4f12d9d110937b576f4c79b82f5def5af8a25780fd269a6201a1b.commit HTTP/1.1" 200 -
machine # [  138.298359] flatpak[5943]: libostree pull from 'test-no-gpg-repo' for runtime/org.test.Platform/x86_64/master complete
machine # security: GPG: disabled http: TLS
machine # non-delta: meta: 2 content: 0
machine # transfer: secs: 0 size: 1.1 kB
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/config HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/summary.sig HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/d4/ac88b41ba4f12d9d110937b576f4c79b82f5def5af8a25780fd269a6201a1b.commitmeta HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/9a/7c1017a483cb22414ab2b535a58895b11c7cbe569568017b8a1a46e401e661.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/e3/275d95316f7d3e7c7c1bb5db74f7babb78f0ae3ecc557730435d6ba5ee71fe.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/1e/44fea72aeb0c09cc078bbf6e26c1f81f5b1be23f7183779d04da3500e13f35.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/c7/58764e2464518c71af9fd419d84823bab7d7c94d4704c1bb072c9ca2680475.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/99/7dcfd0ad3d75b307cb99ecf9d97862b5cf98ff61d4eacd51d4e68050da728e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/b2/4464d866e13856f20874a55040671854795a633e317752897dc07b288603f4.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/26/988c6c9fba1039f860ab3f2e6dfec2069b2e968d65feb0a2ccd4d689baba82.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/37/13647a5a57219273776827aedd8fa0f03b9e46fe41771388332cf07ae8be47.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/99/7f02b96bd2235ec9f81dd371fbaae08b607dad582306429ec8cc551a775f92.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/d9/8430476b1fbdc3086073c4427ac225f021515f46f049d356c67fb38b37cc77.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/6f/ef17f5e786c5b7228de5b5d5940c07abe03da69fc79697b76d0ff7b9c299bb.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/f3/7043764158bcbe779944953f9db1a25c5ef3fc21d8f91a5bd82ec82d82fb23.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/ce/f8ea585b80aa400d57a35e7064eada554ab6594bb817ffc74e3dfae7702049.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/6e/5eda30bea9893082a2f1fad926e3dd038685ee134c93af286857d444797cb0.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/37/c70bb463bdd2f7d794d720c7309a971e41b0dfb2aabff572a09ddf3c85ad42.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/5f/7cab42ce0acc69faa37c7dd2509dd30c3d8d7444fda7c5b99bc4245b0067eb.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/a9/ea7b14adcf11f4320ca0f875cfabdac437242f0fda7f97c19284b366480ee3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/04/c934305edcf55a6e88943edd80646822cf055376dd944a102a767abec412eb.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/b4/0c55443c7a11ea94964dc2b2fd7b28e13edf3da4e712fc778e06158b855030.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/16/81cc6cdecde14c2c08b7505560c61ed7fcc4e9021e474d5864165a1dfaa225.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/33/d97ca97ac89b48e4d5076304bded9a073ec6ee39c5fdd69c86508375cc43b0.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/5c/850541ce3475b7086789c6fec82d57ef0aa862eb764a159fd57ce70dbb6cd8.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/b8/7082dff4aa454f23d53740c71ea74653a066d26b039f0a8b415535f0d18042.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/9f/dfb82b3f8cace9701f6c59a726952771e124ed44c2370ba4c616951da3f167.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/90/64d42da2725651f8e5fac5c725b5b972c3a8b0572ecfba0f03901f87615bdc.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/9a/5d1b058e110d2994e0ec3f9f10c66893f6a82fcee36d2a563fa6deefed9d4b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/17/def3e279c26a4445ee1f51235ba7dcfa99b6a781db9cfe1aacd09eedd13239.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/2c/a4a5a73d13d9f897f76b605215f01a938b70e1a43bd0c73eb851d73bdcdfa0.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/6c/626c8910bb21974250370bb216a66e801017f98a4373e8f541179318982bba.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/6e/99c609412b6bbb91d3310ee45d7d6764a085f748b3cd4d8b4a0ae4fb719dce.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/90/733b33bbb493e725157a3ef8ce5c38045f616cdace2a550f61005213ff2a15.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/78/84f65d457690dc0a174c42b4c1651786b1dd60faa91e6db8bdae1440a0a44a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/64/6b9d6a749ff3450cca300adf8821bbba29a07f0d6a699915e5e3710138ff10.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/f8/b9a97b7b5aaecab812809f98fb39bab95e9d41fffb96a243561aaca184a47d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/95/7de9681f81e28b8434fb54c3a54c9f6a65370aa190e86cf810cca5747f48cd.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/a0/90b74391413964e10f7a5237a10749bf4efcfd78bc36aa7d6216c03342ccb9.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/f4/1450db59381ca8c7949b7dddf8b5d56aebe173f23fca1a9e7af460cb299076.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/fe/56e40159145d8a91912cef631d186f19c60803bd072e42a0b7b1125cbdbb7e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/1c/52dd43714a6f717314ccaa11baa343e3f757593281d461c78106f10d10a613.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/a2/6bd3f9111e53b573f997fd4ce2cc66f4d50757c79fd11f59551f3c3292a97f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/f7/d06492f46b36420ccf32aded55487007a5390b9f0effaa2ea1fef609ab49b4.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/4f/abe963bc552f4910c04cfcc45c33bfd881d4c57ad26118a64b84fed427739d.dirtree HTTP/1.1" 200 -
machine #
machine # Installing… ██▍                   12%127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/5c/52081bb0845633c484cfce0a6e4ca00835e55254f75a987916e8e843142840.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/91/7d312ff8f6bae19d12b608b1ecc48f0ccb818453c55fd9b9b4439b29ea8087.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/00/f25c556c16542e614a4b2b0394d01e4a23a35e32a3178f590991cf17b72960.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/55/0475f1a5e186e15b3a81859e60748d768bbabe722d7405f6a8cd30d3e185dd.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/82/07c0f4566928c1cfe7b080b65a920f4c5a19b14f429208c79693ad9f0419dc.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/60/9371a26b908ede12b11e48db5db15d11332e307b47bc51966ef304a0d48f53.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/60/f1748dc14e95f1c9f33538940ebbb625f50baf4c744859996ee8de8da0728b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/31/363d1653d4a343ebf5d270b7aff0a0e3374447ffdd841e41a9a87f1e3830b3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/bd/6f03beb7343ef05933690d722babca9d596a74d73a16299c9b8a815d3b255d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/82/217474c9098a31157fbd03513590e8bcd601db5f33de94c3a28a82d96b2059.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/d8/ea8375e1495e0cd2ca84ef8725f2770f7d3df0d2e3b686221c16ec908096b3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/48/becd85000f2a5b8a171d8a54f6fa1f43dd10ede02a51b55f991ea324fc6a10.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/b5/6ba9305034741d708e52a9588aac08e212466c255d49d54f8507271120b25f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/8d/f6ff6409dfc73eaa45e9ae98320694539d51f4187c935b872a35bf08b5ab3f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/ad/7bc28337c1eb480c995435b3c25129a278992adc61b3e10305de7ddc32c455.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/3a/5de2747d1342fd78c99965c77a1fc34a5e97bcd06a785ce501e6166ff1cf56.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/9d/b1933a55b28ae9c1851e879baccc2a526b27c379ad278328c8b7bd08d22b3c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/4f/8f6f0ac3c8d91f7a632fd8c54ea0540bbd93181ce73f117448354aed239a14.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/2b/9c5e1aa91cc99bdfdb1cffdd4f8d8f4f48438cb6fbffe9f847e6c41113b940.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/fc/bd24af901df54ae75fbd63d7af588c9c36977ac5791526bff6b9575106fe94.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/c3/65afa3af1609aa36ea0ba240729ec58b8aa60106afa0a14a84315e26343ce5.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/4e/46c857e4c69feef4218972b69e2abddf7067136c90aa1ae397afb7a4574edf.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/70/5f9e60d412bc0467e5ef667f6d01d0a4fc68a9b091e68653cce067078925ca.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/48/09accd1686b707239b5540b10c3a46f162e7854d9838e72f9baa21ea3833f1.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/3c/0d7583d0d5a4805ffc3a5ed27b9359bbb3c6cf345a3bf4abfa320cd7751d52.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/9a/a8e2da396f91ee5ddb0598b2a86cb6ae59951b175f97f474edf5fe2dc3cd42.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/8f/109cca539348dd31243d2f3ab0bb4b3815aac17052f338a6f62f27e37fa497.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/77/18e4a2372530f2c7ddfda80445cf154d91b4ff2f831767098fa9d7bc0779ff.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/fd/7ffd053b222d00187f947dca787a9ab5ccc6b64f69ebd60d10c071b837345c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:55] "GET /test-no-gpg/objects/67/31451a373ccbdb3b4f9fcfec0f89bd0edc15b9428c483b788618d8b2722e5b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c9/e108a07521b2a967db0dc3920a711e75768a947d36530f93532e0693c16fe7.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/3e/1155143c1ba16ba1e6731f8a3bae12345c3a6ac8fbdae105bccb3915270030.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/d6/343d8d6b5a7b39fa2cccc22867200456b3deafb85a9a6ead957f23f076bb1d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/9a/b514a7fa016f20aab1bda9a761796660e757c111ee8f95d5e4c131a5648c72.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/ee/5bd89e532026545e4139d6ebb5cd13da11c37ccb54c790a4d26a74c217d21e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/9d/68138ba78a00e4010cc0b00f7824c94d7154381eb3612009ee63781faeb89b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/38/9cdb31b1a375fa19a246cb838d2373061336f5e72164824c62ead707c7e05f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/a4/780ed179c16771202e12176875cc04f363524f1772aa2348459d71443f1d0c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/fe/a001fdc86fbc0788242925ab79e330296f9f844ba061c92aa62db1aa671223.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/ea/7531693c9eff6e666d19133c6be925ac2d50b53c3cfa9969e5f4c8b9600524.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/75/f710bf0a56ac765ff63e91eec1106f03db54a484bf8baff65dc17f5700b498.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/45/c5659075e78c53000846e7491fc09c3f27cff3573ecec0fde6fbcc73f3911e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/69/ece7ac943550dea86d15b482b2adbe415b218bfa45f749f77741162dac69b3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/ec/3018dc9ab7c30fd044e935a172e38448728366256374f51bf68a5cf75cfe7c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/d7/333bf282fc2cb55d5de9ba6e7730b5f4bcb34c107462536f6bf7156b6feec6.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/ce/8128037ed65777499b359506d10701c57fb0b6d5d6a8f02bd32f903bb9ac7f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/de/d33c29ed0d214cda7b9c274c9fbc73c3b4f57552ff61daed6dffd9e8e1f5a3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/7e/6467bff6313c744d00c741be12c105ccab1e34c1736b49beb073bb80d4e83c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/e0/d66ba7557cbc2b6a39ea41d1f0c11c3a613a7e4a71a7dad85eed3267e41757.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c1/18f555ace73d54a5290464c78b4b990f90b319239968c2ebe2cc398619257d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/b7/390b09c8e949a091666e91009f33214d18760f5894ff10f2432bfe043116cb.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/b0/ef9366618c5aa18112df9d34e107cf396ac546f43df3c56ad7c664a95e5eaf.dirtree HTTP/1.1" 200 -
machine #
machine # Installing… ██▏                   11%127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/59/3f1d9a8501b48cf8b04ae6017355201aeb267d99e44f0ff8b8e6bd994e67fb.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/ca/66553f9b49eda526e1e8c8d48789cb9b7100ad7f6ea89b49f27ec4764011be.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/aa/c4e674d30b37680d29221ac939aa1320caaac2073c2b885680b505c8cb9ba7.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/06/1b68c0a714b96b21597384be44138088409e24265cf9a14cfbe8cc08cb7de9.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/60/6deec158d9dc131e50e6ef372b21932b1ab5b87c645aef2da254141ffab066.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/7e/c64e62f24c51053f43a40728cbf3ddc1e961431eb76f597dd826550d135f4f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/d6/b51c7ae654be781ed559d44b6d01ae9f53e1a435eb830c91f6e0150e5ceb18.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/74/b70be859399ff1f6752b16c67743e45c5b344d481bac9d96f8fd3e98ca5a1f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/a0/2eed26878a185ff9450052086836acfb2f3b96b01dd938baf4b72903e30a6f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/05/8156702ade9fceb6a606011f3f391dddcf4d96f5633dd63d1d2259b11b0a93.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/48/fd442c3ab5cd9230b9d2a3cb7b6674ca3e8a95ef2fa211417202fa6047904e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/4e/8a1b08c88026122a0dacd2aa2eeb161ad2134a69ea10bb83331503096adc58.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/eb/93cb01a47f19e8658f3071e689448c73a6c4c48a443e666aafbb6473b1b0fa.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/7d/96fbdb88f7766ab65200aae325dcdda5b0a25f93bf0f2d67ec40e755606f75.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/84/2cd2fcdbf1e9d963ddcf1e8576899faffbe67ab0bfb464e008330767ccde4b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c0/c8405132f6c90f155cf04d11f9a01c3fb24d87e18fdef07f5715e6672b6211.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/0e/7c574061efd23894a9b236571a4b7a42a6c65f7b9791826ae9f43b616a0133.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/58/0e9a80a5a4eb796081c7a03536a38a130b3399901bd12dbedf5c0d268d52ac.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/78/70a83417808b1749c25d1ed3d035cca80935df085d4d271254332258e1306b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/2b/9dc3571fb432ac0856b7c1b1e45231773831abdf1bc03d376227da94610fbe.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/05/46359b9cbc16cacf044019ff2593f7aef230e16918cd7b011262151553a393.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/14/a1704ddaaa853ba4884be19042eed8ee7f22d975ab39bb973d887691c05326.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/4a/de18068ca2e31b1e126e886f4e3246e124c6293efe18eec04ec4993c61dd90.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c9/e250bef6eff057d3b2b42765179454061a5b0a47bf56a9238aaa00d5888b96.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/ba/645984f6dd832e807175e54b466d573e2d2095479af7b2aa136810858e4220.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/d3/e923b954c75adb3fb2d8162b01cb52a14a13b42ca5fdecb87cb80983a1436a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/2a/2a5fbf01990f5541d79c61fdb04cdd69910cfe61d3b51b379b6689b4dd0479.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/67/0589eac4ce50d065295895179c919b13078fa90ae85b95d56c5e7324115754.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/fe/a265dbb2fd1ac43d0bcc8a64ffa1aa447e9e64f137670e3eef52a2e11e6735.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/9d/8c5e7472b85417a6926a7dfe127e429c58765cd3fa820c8771654638f3cb8a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/08/04b6e57729c372fa3b8b432e44631452cf148cf21c7fc2a2f466660be6fe81.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/50/7e9b6a2732103cb152ba83a2700fc9a3d32c98dd90e46ca4b3898dda0ebb3c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/29/036a72d0e059ac7f9b5682bbd8ba7bfb64a8bca746e44673505decf8cfd2c9.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/08/c84293c59205099c02cca22118fc4730d8d63ad1e78dce6b646e539d007ca4.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/61/40b2c719e791fde84e7d9db55cd21ee5c03ba902002de6dad4d4e35b1fcf37.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/e1/64207ec499b5df71f83623b98fbab500d3ebe053a8ff316e8dc5dfeed96086.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/21/93e7e43ee0eaa31c870bcd2b4a30630521bfb989dff094ec15ff824ad61c3f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/1e/53c72792cf2ba2260f562f409977463d90525cfbbe197053ce289a19984b47.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/47/e17a791665a84dc2fb2c1c3a376d91edbbdaeeb7b7143daac17899fa3dbb52.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/01/36a105addb6d3b41bbdc251209833853935627986bcf12b9502b6d53b902ef.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/4f/0d13df70eae7124e141a3f637256bf90ebc9500d9094ee489937e3abd1bc36.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c3/7cd9796a2873e62ccabc243b6693cde9f256b4bef09d4125101cec8ae33d1d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/db/12251e85eb20988361fac479876359e0c2e56e25cf933fc14a8a025e8124a3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/57/1c977cff4ad8a86c6f6c746c369030f6ac3cb03f7be924190f00f8cf4f6a92.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/1d/23fb59ba0d0d54901c42f8242025454e1dbbedb247040bceeb071c14277739.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/07/615b10644f466a8cb3f7759ea8ec357f84d1eb61035934403f7ea1c900779a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/67/0a743ef24e25f250a7a328d9c4525bebfb7746ad6524491b9b0c37619bc322.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/2c/0d007c1218c026af33d1d0b6db01bc1ecbf099d0f3b551910605dcc55acff4.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/7a/c463e4145cf5c2096d6665b7ec53591347ff2a5afce29c53c3da8b28217351.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/67/9764039b3b75436844bc79ff35ae53a3e9ce6fa13bfadb81e096c4e3f237ea.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/87/82110924621bbbe8ae05c2ca311f920a30c93ef702036bafa22d95b894b2ac.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/91/745e441a667314a48e75a5aaa5496345acbfc25234b51a98a568b2cbd35019.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/a9/7d040d16d32f13f00715cfdc61b20f06a1b6629cd6d6e40831dde284bdb776.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/4e/985dee2bd8e10403dae3e5125595c4ecb19b9836aa3a8bf3fd944a0381f469.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/66/60f9dc5ad56599f244e18f9a134cc7f6c6267eda1a37031776c4f150ca8600.filez HTTP/1.1" 200 -
machine #
machine # Installing… ██▏                   11%127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/40/9220c6d978345af4041907b7f9fb45293e3b9150d8d8b4b632f7da351cf157.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/61/8711845f700479de30f9d8d05435b639e710067b13738a7ff0c3115c898497.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/a3/74c5abc67bb05c55bcbfa241e705d8ae05b82c9b3f6328b67ddc42fe6017b1.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/a8/bcc833a1256f6bab20acfaf35f9f14802aa83a110337e191d82c1a6ad0f6c4.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/f1/5b810a5c8bb5cc7aa5d2144249f87b1acae06efb878553a2ada4ffd31f81f6.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/6d/3528c2423e9ea13924bac66a53fce7bf622e1881e5351399f84cc132e27368.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/7d/3d4a7b8741f917376f8712ec43735ca6ca2b957ba37a48b92b45aa4165c19b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/d5/39c76ad1dae1054c8ba339c954f2dbc1dbab4fcfd2f792bc61c8961431e139.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c8/aa24e9681a0251cc632e8831ec573e743365f13e0fd9262f585b418d8ad9e0.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/3c/54ed02889bc22bd743016e74dd03adfefdb227ea2ca3e582765d68492e2b0d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/74/db3081182c382f0c277c2c4bfa999a8821d6e98825a6db8c3933a40908fe82.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/85/883d25bf22daac9101d01c699003f970d72ecf9bcd3cc7e0a1cb560708f287.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/22/d74b122c8c85dcd5976b148559e2480ecfa7ab28eeb7c0e8a92361b8b82b40.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/5a/43e270d0b525d49ed68a509181f675c71ac0f829cf98b3f175465dfa92247c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/3f/2c3a97a5403b64c4ad5cdbfa8fe9868101bb55c57c0e490cf29940d0ad8807.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/13/fc60d89cc3206bee0d73a369504249aeadf1f71381313741156b38a5a7e40c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/a6/c5d19b68daf09c334be5a50a36ea3990fc5d9833804fdc0370bc7279266ae2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/3f/489abe98e4968cb23b7a682a3a06fc4bb29a8f4b66d5e529a63d1bd490c65c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/20/93fc9f856ea773e5ec5edeee85a66a876e625e5bb6c2f00a71036ea8441f39.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c4/40b06b3e56771cd9ff54a2a7eb18623f9fa149a25521eb8279fc506598b217.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/98/34e840607791e6eb6ea446729c191496f39c58a190357f0ff83fb446cefc8c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/6d/8d0d57d8078b9f5d5471076d139266331018b4539894a682c768a6a8dbb47e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c2/ee3343cea25070c7523c19ac9318512621e2faa8dc9319145962ad227d6310.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/9a/04c64b28d7eba1026d249058c74f511d8cfa812df2b928d9d18820e061af07.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/71/5abcb92f759409f80fe334fc31129574652ea52f5942d5fafa306c55616880.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/2e/b8961927996c3ef1cf36b70e8e2031758e820f46142f928c21f32190c66b6d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c7/960e58d601ad0162ceba7886c6c0b75891ac21fb03d3e5ab7ad3c0e5d5a19c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/8f/e794166256c3ef4422f06c8e710355013db4d8a09c0682ad3e2c2ede3c09cd.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/3f/1b10cfd1d0e89730e282a37cf969ca76f9b4d98ac0c29eea31613dc0642ecd.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/b0/7c5e71add14b955f768e30cfd3b3a5db85a5a3d40b7fb936667b4bd6ed1794.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/03/2e2b2efbeb7674a8340cbc80489204e1e68020fde6bb53de8a9e4e9da3aa05.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/83/571650e08acb3930f1466e6da5487f256939c2f0ff5c48951fd6984108051e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/a6/de3969e5a407bf189bad3592a024453e96572a1542f378dcff4abd366ad69b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/2d/a6c78e1bab6ccbd6c289e3f17c8d3e25e4ce4271642a4e36e5da2f4918047f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/26/8d2d4c5565cc0f00a27bcbe4de4377678c729713d181dc7edee2c0f372213f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/30/88e3f5d019d1edcce5519fd7c044f4fd215a57adc7b94d12b220eb539e343c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/80/a8e14df7efa565e3c5e7b25c13db7b202373fc1944bf3afd402c47094f6182.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/70/91d6bde3285a96924e8a9465a418a4e5839584d0d3c2b6e700a0b26c4e6de8.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/18/4244be12b995cc94d9bead3e46547c8ece9293069476764488eb58f99d4008.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/d2/20152cf8bed3cfcaddfebf4cdb554fafade5cf7adb8167ab09b0991894ac1b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/51/0cedd12683c3b7d7d1bbcb760f033ea116113d33670e478d469ca8418bfa2c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/86/63cb9e3f129d00d0f964e2323cb894d17db50fc22a504c33c6aef89467e56a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/b2/8b4a7803f7f758b263b8039837ec659a9bf752dc1539cfb490c0ef40b3a7ea.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/ee/8ac794ab2cfc6deea652782c68f390acb045d3720885ee56ee0b4b6c673dc0.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/01/fd83a345fdb45b76202208513b0ca21536a1af17e2644d3a471f44d3c60784.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/f1/db481aecb9de14abe66f17362e3598851b47dab32540ebbadce4da23a146ab.filez HTTP/1.1" 200 -
machine #
machine # Installing… ██▍                   12%  2.1 MB/s127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c0/66eec6b4f98fc9132d47b507cf5a91d6b688a5995bc3975d287cd5fcb9f914.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/cf/e0869dd02e59bd2406b19b121bdd432fb711ca8d940f8ea4086ed93f3b1be3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/e0/99f4b8df526548cabecb5a8069f6f858f4250767e857e94fdf3a59b7ad239a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/e8/d81780d0282081b43d0a9ffcb39e28d5022de75597fa63fa4d7c3058558d9e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c8/92543f46ac48253a49b3fe33abff2036d82a4b6906b88cdfe3a14e2a407b59.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/9a/6d63dbd2c4f1469bc85164f835670316e96cab4226fb566da19a79b0145d6f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/91/70476b349bdbedc71f3919e2e73fdcf0b561d51f27aa55161a8379a15110b0.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/8e/b736d37e3a27b34318ad7b22c5fd2e9e5ed9e76ddf31b9e4c1abe71231cc44.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/74/11b4ff170c42939e23d2ffe13eb38d6d66375b255a1ec435a3c9b554d87cab.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/e5/f921165ceebfbccc7c19b598a9e7acbaa0d145b5da2dcdb6b6bab9f16b7fd7.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/b8/f39da6195a1f8271be0257413e50d449fef7d7b167d9294b87db0777ff48a0.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/54/9edd3daa1d5da7c4cd934e61b43fea954dbb3d07b858105aed22f4223465cb.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/e2/f2af8d1aa6c85ff763d3ca6c950fde167365910ef5699f77c782e0c5453ba4.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/fc/7b274704795783dc78310ce0c009198bbe6cefe62d6c6bb01ab95213fb8afe.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/36/661b680cbb86d9f68eaf9214b83f3e20a1b82bf806634b8532f56d308a2c12.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/26/cccc11d0414cb540d0dce0605ffa850deab7986b35a7886224fe6a60f7bcf3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/f2/a6d4a64b15c573bba8f869ca9dd35f56c09c03fe502e34edfc0f6074575b89.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/1d/1eca8916ce985b99d99f942a96881d38d9dfb966d19f19d4ff09bc9acb2a7f.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/5f/ebe1257b92aced3a0639ce490c80b8c05c9ad64db9e3271b23cd42d219daa5.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/9b/3026b24768edcd843257f11048573e12613b0fbf3a7a4549bbf3be0d930928.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/84/b426fdfa81fc6242263286bb871db1aeb80a899a1eaff1088c71d537eb349e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/fe/7eb078dce96148e79558b9637332959c2b7610b83906a3c205c8d8c9d7eefa.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/4f/6403af73bf392dc9091b2ec9ddc66644928cc49167898d2880f7d04f5787f5.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/e6/826332cdb9b6285c60d1c11fae7a3540756c5428f5c2185d1867683516911d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/44/dd409ff7caf388b050d223a7a223702e3a336c20868fa58573a55d737a09f9.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/6b/3bfc6debe5a5513639e32e56881e85c09e6e3c89c04341d7efae8c3adf3700.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/1e/45d3d7e522e72f38dee8d4323ce64370ca3a102d3d0f59edd543459dd42561.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/05/784663262ed19340ecc8ce0784bf0cb1449ee62aeb1ef8c18a5291a653447d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/b3/b13ff3497f875db79fefcc43436d2e24a85f794bf31829e01a988ea74dd718.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/7e/72835718cfc1479e36a676c410de72c62d0c0db359721ed8fd3b210acd73ed.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/d1/d2cb9bdbd999ade2f808766081581ac55c771bd2b10dd8b28158e99d24500a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/4f/fe4764c48250d8c31cb4bd4ab04a5912d0dac64e2d797906abe7d65fcc98cc.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/82/4f5f14b78f612a8fc0d4e93ec7ea9848e2352a47ef12674309b1eeb259e3ab.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/eb/c197a3aeca447a165fe9b9defdd10feb1fc88194699776a455542b2c0b54a5.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/3b/015926cf99b5c56624072cb090ce11eb62ab853fd98b4c85f527675414522b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/55/f374501deff610a75e41956c2e5014d296b5e6d425fd9ccfd8468b5195daf1.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/8b/5e52633055a2ae0f177f4e7a78be584072f49f868e9619b7825abe5bb0b941.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/60/f5657ff98d27ab5819143097b76e2db3b2500a10e17c59bd7b025376fea87c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/b4/2912e28ec81ffc2f43f4bfa17174f2fda66ef481d6e30d29471fadc827cdfd.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/10/18bada42ee3cf86fcd098d2442ccc7e710c692f2a3787051cf250ea4a8d2d0.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/82/276d62d03fb06a8591e3f7a05191dcecbba3387c9fc9985130244854070ce9.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/7c/3c80668da8a061daf3f111d8ca8755d052bd4d1aae76a983b878cae2c5bb93.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/1b/f614587eda21840f83b661bbf8ce9fc6fc62faf8b861549f06f15488154f6b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/11/30384682f8dd17d8a84cf4e4682af897e92feefd7a5b95d54e2c080552dc2e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/69/b7af50603b94328d70e2b97b440fba1d7738140d826eb1f59d7941f04d2c2c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/9e/a7670f55f0616041b33309dd7b676f4facc03a8239477b6f031908ed44a79a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/04/da1b35e8f5144398ea049eba9b9762c2585d6b53d2ecdb71c5a26d5d234a8b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/a9/e231f1bf2a87e4c8b46107cca2c68c1d85bef6ba2230a5291c6b98a4e66818.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/c4/9101e55491d68e380ebb00b3a325de7d8b0e75a5bd662bc5b77a8bd43cbeca.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/12/c67b2fa1ddcf1a7d5a9d83ab339d35842a13303dc06c9698e542758347d0bf.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/2b/64e42bab81cd90eadb9cd7c3b5e5f82c73e126d25f0ffaaba91a64a3727666.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/b3/fdc4c269d3bf7980806ab1709d3e9326af236a6407ea8d6a8408ac21a37e60.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:56] "GET /test-no-gpg/objects/78/1396a5a5a860e0386df9f446d4161df16041981449a71c79a65d272ab392f8.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/5d/333b7824013ab2bbfee4f420bad607c9c69b93cfdfa47c43d6e8cfbccfa225.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/7e/0877df7488314f221f1cb30ee61ae11a55a49777902aa9e5f18678c0e47617.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/61/9a80f78cd2edcfb0daa71d06eb7c624df8b3dc4a91ea6af56f95ee61f424d7.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/09/222854e0a533d382f312feefa8f1dd9061fde55b958d2a0aee7463ab6f1a8d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/78/c517590385997d10980668d9f52b4338aed9254368b7fc049e0fc2a96f1786.dirtree HTTP/1.1" 200 -
machine #
machine # Installing… ██▊                   14%  2.1 MB/s127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/bf/5159e5aca70a8cd5f9b17696428f8982a36d4186c0b3b518d94c5f9fcab895.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/4b/df152d45469763d1597c6423be84226c1c4adfbe7f309167699ddcf9753bad.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/47/67e204a9d35b57d4dac3c0fdf5b8df574bb450264725f72ad70f15807d054e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/72/9de49678844b04b8f8d74e8ad18300add72aa8d6353e6cb8e62392817a3181.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e6/eb0d09251e52bb6fcfda1ec7ef3515e12994019776ebeee05420e0bb666e45.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/a3/082153308def3f9e132336a68f35745f1a9c80c5217c06cded10829cbddf0d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/8a/b6d7559a13cfebd9f0630bdfbeae9908ddc83d186d5c4927bb3031f938cb52.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/66/0d66cb21aca8eb5c14f70c7cc69ad42ce6347e47c2cd3f386120e9a1b54bb4.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/c8/9190a28f779f001b6c95a11256f719ff1993c2f233fcdea2f3237982a10765.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/78/d12edcc4f11d9c531bf99c90ed3c1e5362f41ca340d390a785c2a683ec7416.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/67/2ac4daed6d2d7154eb9acb5ef6d47f160dd268780f8bea75193d58af1d16db.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/2a/5b5a16b8cf964f07ef4e46735a5c57c59df1a40ffa9da181233b909a8ffe5b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/5d/d7bafaed3c81289259da449e3304dc95d5b6172705427a8480c11651d0d955.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/f8/1e5df2cfe3b10ed78e8fb3feb0faf59fe7c2c2b21593fd87eb02143611e936.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/f4/4e40dd13e6da42eb8f3886d788de58bfed031a1559835221b673cc2aa9e9fb.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/26/90522108483ea9950e1d49f5643defe980510325a700da86ba7c1c1ab05d6e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/2d/d3055ee2b37e176d2ba0ffc225935daa40b1019bbfedb8c74a22be23d95b02.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e1/23902ef511c9aa70082d6212126d368e1a560d8e2066032a86d5cae37370da.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/56/3a485af57dec4574d8c85471847e64b17dec4de9e90a0d6c0998e55f4871f8.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/08/39ee44d458f3d84e10d349e13869a0681b1ae14220f293e2242979334df360.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/83/091c59b2c931fdb264d8ba2eca691350cfbd49ab4143dc20d6a7f938fa2cd4.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/73/c8458e6bc6067a8e8a3aca8be0c09df6c0e467185b1f0a2f619a87f5858bbf.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/12/af09c4b92bc6013653765387fe56db1d1eb511e4eed6e74d203eade68e2835.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ab/cc0b4415788a3d61363ca9a2e2286260d2cf632c0b55aedce089f05dcaae77.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/32/452ea8ec003b68b863bfc1d439ed5957d090e793e7a6eeb0cb6b77613f3c9b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/49/17abcec4edd03ce2de2ce163297e053293d4bba9d187bc41afa5b4330470d2.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ae/5d12d9db9dc738030798d21aa257d648fee5d77db772945409e2223b93c791.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/20/49fbbd76dde2901a411b4a0f8d26b7e00379b2eb124e1f192d7bd235a0cf7d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3d/9375e612f08b35e3a79f0e08e5ba438c85683fc86c5fe089b39820f3f988d2.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/82/8b2908848493c0c30025607f737874fc7a6e2cb0101b60f3e3cd7d2311b823.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/27/bb8370fbd23f76ff23f3a63e36d3e2cf73aa73309c22818d9630ddf8d46681.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/70/fc062c9c6bafa3284ca782d3d11433008da30218a80afb61be73096cdfd88e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/6f/f2c4f328d7003f6b61c77ab3a468b36aa07df44800b2430e88860922859936.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/88/1ed13c15272d1a469314c570b6356ad70e02f38ad046a757198d2375687ebd.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/8e/7e7c289abde386148113cfad2d3f689f4ad9c76bdb4c8cafdd4a122e6f1bf8.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ac/ed20b9ce94b8c1dabe2357ca557f81a263c29aa5431a18fafcb9f9eaac6ce9.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/79/07f0a0327e090df84b570371760306d041a4a6a52a9bad73bb563fa840481e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/90/38fcc988b64855a9f65d2dedafcc61dc95aed43c243a9dd5d3ce690d727c3a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/d8/4eda674d7e8acd7759008fe50cc1febfbed49aa9029a3c524028938429398b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/2c/188206a8aa6bdedc96e3aea05c4fc31837065017c07126e1d2946e65ccbea3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/30/b42bdb5de39a52ee116fafbe874644836834458df1dd9d31e881d124f4a84d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/21/e688f76a664b68b76279dcfa8deea66cf8ccf15a1dbab99403f119113649ee.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/37/ed28c1fd7e1a49a7624c4fe7165b55062db9ed9f3e5e614da8293616166f7c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/b6/60331b9e07670f729fe5c9b8e7774b2beaf2cd9252f8d14b1de55fe521ec40.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/6f/a9081f06d7c58a56fa40f35c837e963dd20a36f5c5eb5c3df640b3eecc6ec9.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e4/736d5cb524e642bf7e865c5d3a4b5d0491f35887fb53ea0e6ceae9a88f44eb.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/85/ecfbce98dc85efc14b9243d594491f97a1038b5a95db25c7677288ea102061.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/74/7c289614bd138377856e6bdd6907937e8a4dc3f2db739f5ca89f2663193606.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/a9/a84442088321075937760449200921137920b3b61d82e989b750d8be8332fe.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/02/9a2d439d21f4e5aacf80846afab5ca20931df3664609810bf6d05c5dc085ad.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/04/0d2f6b8fe4d2bbf1355c9b92c0cb1c06ec11f7fa14e4218b2c56161e4b5b83.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/12/9534f10612a8ac8a83471652ae32283873bef6bae9b5fdc8898fa4f4c60fbc.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/44/352b25c6661172d4c6fa373b7085f2d6d3f8f10fc41c93616ca5b540446adf.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/78/d292b3210452fa2fd16f12c9e42aa01863810205e7663066ed18aba1171213.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/fb/15347da82be4c20fede632039afd0c7c82f453d754b18bd254736292452052.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/46/5dcab24395f05f5adcd238d51e496d1794be2efa474681f5f8966b8fe74a52.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/0b/fbf4fc006f4ba8c7b5e14419f9c82b7127db1b8d4d713240785944f5e68b8b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/be/439146472c48cf2d4aa701e6d458f598f5a543e8765a5529ec1eb150f7a91d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/b0/f8c8b3d94374a5e52906b1bc0f11451b54611b4f543960ff4674205c4b3f12.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/23/c4ac73625195bba0c574b4f21a54c416a99276d3a1dd8581b207c267d2e943.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/8e/0b3e36b02fe45f67c615581d871b0920c872ca8b0d48a915307237ea036706.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/9a/1d09e9ed92881ad9e530867066480cade08dd4821acee7ba6f72262b42597c.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/89/7e9e5b84d30e8ecec6f9df95193056d333a69df478ca629eaddd70f9123285.dirtree HTTP/1.1" 200 -
machine #
machine # Installing… ███                   15%  2.1 MB/s127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/56/b9b084c7ef1185af82d69d158dd0d710262e53abe7f11addcc1d095260d893.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/07/d298f12fe4e28f6d58c2e31c3f5491f48b8726040771626c5e5d0156207862.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/42/24affa0ce52616ab479786a00a5b5b7f372dd02fd8baea66f75f98366c5e52.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3b/6f3c4d7659451769fff3bd536505eef10f98d85c55bf580d90040cf6cfd8ed.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e7/c3ffc3bdeb7f78f456bed3a2f9475d5084daa99e6139467d9e2906f2ac7daa.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/34/55caa543a0c4b960237da5fa91483abe5af45e1d496ec41c135425bbe9e603.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/68/72a97f981234ac68d884a6271fe7842e42dfd6603fe4a86886ed5d3ab279fa.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3d/ed470c7d22dcb31c59997689c8d215a749e80faa40a70b5cf871fdba6a6371.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/2b/9f6964cd042def6b1f70016022e57d0b6465135bc9a9be75c4850299b06412.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/8a/7f52274a0dbe1d21f09e63e785fd767397ef4e4f2a3402619a213ec5d78596.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/51/59a0e8c2739070657cea29d6d5b8dbe4dd5967f0a89ead5377293669fbee01.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/53/65a7f0269a6d545594f03ee6fd53a0ee6c1e88aff39cc283b07cc1b3ba9bfc.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/8c/29dae58a5e8ef7273ca707c7b11cc683cd01109ac8d108daa1727959f3c65a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/01/c698f287fc9e5585b0b81c09411ff479e71262f1697c496e7e1b43bf218b64.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/b3/92a1e4473fa72f73b5511637f92ca9b9a25d4a876024122808f8a37c69bff3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/2c/32d9de03a64dc0ad1c00a0854d8999e7d6c6b1e2167c7675d6e102dad94342.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/51/002d66d8f756cddde7096e2d682d173251cd97e06b4a15bb881e792f647818.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/30/0941871a0e7cb0cfcede4355af0aee0e8fb2dc8a6e6891776a8af098c9815d.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/95/da95a64a89c78f8f675f07da9cb4f2d97372e24fd902c46e1715084da8da92.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/a4/af03cc74dc6da3ea438a91d4d665f931d1178cafff2b3f092d6c6a6dc4ea5a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/18/d7965b4acf80a252078d525f707c384cdd3c26046b94f31257dc4e86588316.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ef/b058faea86034dd913da5755cb0c567ef234f47f7267e2794e2f57adf75c48.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ed/14fb5fb9577010c3b03c601200ef37d436c9b639388bf8279cbff78443d843.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/2b/2fddfeab918d3bbd7844873c44c624a77795bc91c347091a822f05c330bae3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/73/0750c5ad5d8334227530c1a23aaccad1f6e4cfd160f48515b4dc58a0d889fc.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e9/bc5bac7361c5c6072dbe2417d7c3e49721779205a48d3e55ba920d0a1eee50.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/1e/5555536f8eb06bbf3c1ba3eeb0a22ddee6fa6f0ff3f200cfc42c566e6e1d42.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/fe/19b489ec1f7312fa746e475c4930269e54bbd97eb05cb1c5cf67dc0c8abee6.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/be/f048f736490a271605ded5b19bed2748280b563753fdb70f8a513f7da7d0fe.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/39/5165711877d79eb8fde268740e7064df7b73a5517a79e15107d7a8d0c8e55a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/8a/eec86c7b35c1cb588f7065439206ffaf67f12c10dee80d3f8457fb6e62e5c3.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/36/ab243b28c7aeef383956b00629964706ba378c940d3004f7ea749d243bc846.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/8b/c64a9b331469508a269e0f707b7d6789553b0c5e55b0db3dc134907f7d3f5e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/7a/94c3efdbb5c26476cd124004dfd3aace1ee17ac778bdf4a2a555e5d4e474eb.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/03/a9e33cfce007b56e6d3c0655cf3c100f9df52e07b5edf6ba40bffc2bd65a5a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/7d/5c3702e05c442ed5f05ff6163c27a931136f5147d227a3f7d97dc3c7068916.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/5b/77a5a6096354b0c2aef79ea1824f08387c19b147b494b164605a4f22d24a4a.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/1a/bf37f2964469a3bc83bf4650de563ab69fce5e327e2f21786f1ce9ef315933.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ed/1b600f2e300c63044619d24371a991c546ae8df262cdcb4c8bbd3b74f517ba.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/d0/dfabca2757c905d7bb1c469f5cf9f1b3d4abf2994025f4403f2a1dfee30b92.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/05/ec0a46c21fd12e5d541c1036239824265f23461902dc0d492fb475b21a60a1.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/b1/99cad0cd20a1b8e5f3d9f87a9dd41fcc2398a5e03e5eaf64e39bafbdfec629.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/89/059f0d20b7955316429f0fa967a08820b95bd41f224d7096cfaf95dcbff041.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/c5/16167d13ef854a7f8c2aa3d6bd8e056bac6b0abee89297e76735a25eb0a351.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/eb/d63e8cbc8b15b188752e2f0aa67b5e9e2703ed4eccdb229ae0dbc67516e361.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/37/6155d19b0d9fb6eb863e2de879839ef042e1b977087f63eee6760213f51ecc.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/0a/857c1c8c3fc1cee0fcca368343ec355ffdf88c3e505ec3a51a0eb20b3ad8fe.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/17/d3d9b710151419a7e4ed78ccd6901b350b80922f31ca0b34666c20bed668f7.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/dd/d6b2ee05679776b859e2616e0e5be7c6506869103ceea06eb7435d2ece54a4.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/07/331d50a3f5bbe7ea6fdefc11d60a469eaf98aea1810878f42c5bd2b47cee0e.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/33/f1dc8de9d9aa2e5c0f91fcc5678b0822cf9f1016d96bf5825918099cb8bc83.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/49/1858d44578a3e80e1b4fc4f68ef159c0289fac69a54ed1bd122ee0cf6a1c72.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/66/c4fdbd0e04505e929b06bbc3b1c6e006470000fec1313d8fed5441df740570.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/20/f676ca8af571e7cffe639a5ef7464e71a43439a84fb8f4688c840f9dc5f7ce.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/33/59418e2764ef379a613b4e0e164e08aef341fd611c8f9e495058a93e339b8b.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/49/044f26cfa33d032aa04e587023d621e6dbfa8814c25eb146178eec2fde0f02.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ef/628169d4ef0aff2f8aa2cef01d7c5aada6057ab3c7cb6def3357a49155b1b8.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/60/02a82f03c9a98a496d27d44c22afc7192f9378ab09d7b9f480253f8bc7c245.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/59/f85e07e800e8f2b6effd381f4ca3195dd403823e39bcc66f5598da0b3b0112.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/4e/f3659644ce72bd9ae4b1e90d79dcaed2b122cd5ec0314eaecd19eeddb863fb.filez HTTP/1.1" 200 -
machine #
machine # Installing… ███▏                  16%  1.1 MB/s127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ad/6c4bea9eb2541a781eff5a2966250b6d335f001405f0dd0d789ab68a320eb9.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/d3/34bf0b571fa13accea0bf3c48ade6776cbf5a5e844b3ea5291a004a22e6252.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/67/652dfdc24ecc33544b034484517ee0534cbcaa520cc3b207a69ce2363a31ea.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/c3/aae4a375a9a155eb07f8c155c98f1a5f6860ef82b9383bdc3d76f931bdddbf.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e6/6e8d7e2257cc33afd71f061bad891026be549f3a418e4e9aa57dbdec66dff0.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/f3/a545acfbbee339daa17cd9f2d413105616eb23c0bcd9dea111d8400fd7df35.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ba/b160a2d174559460c2ff153088762263fd06e65c1f17a132ae9ef162717965.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/83/a2dfd2f186d183d7e0b022ecdee596c10839293741cc43ed5decf2d25b6347.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/14/bb91e73cbb837b78dbbb4b93185329dc88072ec6c53c18a607b6596d8c4bb3.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/24/9151c5b5f4373239e300f88149af7a90242c8ec3808556e8088f0014f977bf.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/1b/c30e666526e50651ab9d32a0eabd99e976f23c521c919b90f20e2bcd49de0f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/65/f46a71f641f2e80dfea7906f0ef8233d6609f806889edd3e1fc833713ff3f2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/15/2ee219ef142a2af67faff3b51c9e33a9df39d30c28c8c974ae3955d416f8b6.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/02/5abfc2b2dbb566d63e1ecda91a69831071343a0df08fef8403b28d57a3ac4f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/5d/d58556fdb40988e8bbb3b5167a4eddb15c03fbda51fcfd5100f528c26c2dba.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e9/18dbd588987de1bab4ba5381728174acb14c004372ac7c35da5686132ce6bc.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/7f/8aa85724bd93f38465d92f088b10575ed3884e72a5aa9659a086a4952090e2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/74/02edf09a087743c2f2324932726208c8edcab0a0441d2c39bdb1f3567e1ed0.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/7e/bfa760481c47b1857fe28f945eabb08c100361384a5c38da5518bb2893799c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/68/5f2cbda381975ecf1ef681db5fa504c5071c35accc54f180cdedbc50a03192.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/94/a642d6dd4454f03cc6440432cff6ffc988993e04b1f2916dd440ecd55f3f2b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/92/b1a8599bba2488d2eb10a14aab400ba975b263596387b8ea76128bfd0c7b44.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/41/68ea41a3ab1232068f44788ae0e697fd77b119ab98b9b296ffae9afa599acf.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/fc/2533a9bea9163ee52a268397bceee4ece5501b6f6f469fa9301626fe418322.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/71/86e079bacc460416f3d793d7f53ad8ba33625b212093f9b552fc33e2f1a875.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ac/ffbfc835df7123f548b521a481b3add7b84bb36b11437a76c4a84611f0958e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/fd/77083860987f778dddf794dd50388872a70c67b06d1b1e38adecac0e18b17b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/a5/dfb23245228deb741c9d2588bdd1b59e969c3ba169100681fa16fbee0d680b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ca/9a270565127d6ef4b409854e9a2f0b7bcd35fb2c93488867827b67c6b8a1d4.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/d8/54909608b0335fc2d665ab7a39c0a5253a61613f368a83e85cc4b75db1020f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/31/b3a0028112bc1a883ff6fa96c9c7890f934346c504ca0ae0ea167d36649642.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/0b/2c42768d661c94f590acbf9f14c25e02039cfef0daf2fd0ca7567fcb361a75.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/18/5e419df3976c42b8e132599da20a1ba5aa9942f1a2c9db135a5402d4a25f76.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/67/1defc20722498a4742de040d2f5b3e7887dbf941690cfd516b3baa573b18a2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/88/e4d8b04febe51dd0d2df0ccefe36add9b813dc8edcb609e34725652e0670b2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3c/c65cfa13cced8f5943124dd6b602eec5dc26d3b8f038e32c6e4ef4b449fe2b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/24/9f200c06a56f2bd5132c6db6c3594dbdbed1538863261f0059b6763591e466.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e0/cc76b10d2016396ee53c83e32008c498bf17132d44162b37be39a3ccf10b59.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3d/11e050cd84f06cbf62c0ab33270e70e6cc39d00ca2b78617a927d90c6f1684.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3c/66950d0b3d0b4db2dfe7a76308ddfec6564689ea559ea32abd143de027d74a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/80/203efc8af9cfcc549f5de9980d15f5dbb538f9461fe823d8fbe1168d6ec77b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/03/4a126f15837ffdaf17bb76d178f3bface81d6990f107f9540fce4b406ae637.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/dd/ff30ac4b8827da69b4219c3e09e99cf1a7c5d27750a1c1ea9f21edac7c15a3.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/ab/1ea7704cd5da83c10d32b95e37ba97fc0584a7bace5fa559fef99e1b39ae39.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/b6/b2980bda0eb231752622747ebcdf33abd2a0462b736b70501f8a3f10ef4649.dirtree HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/b0/5cb753a515480dc00bfb48b4b688078796dbb61eaadb30ec7ecfbb4cfed5b4.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/44/a3b92ac3d3e7da14f811090b017980be56490c528eaac728d47907f5641104.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/0a/2ec5a3e4e168e4e2d20c698c3a49bc2796e2728122b6b7bcbb8b07744a26e6.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/66/8c5c35cb7cad82ba85969c7d7c32aece673f438f4fe8c9c70defd8bff1174b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3a/5dfec8bed31186001d234a42859221513c30131bbb1ac32c3ee0cde30accaa.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/49/94fdc437616b20c696f8d1955fbaf70b57f1c5d0bf65951797ba192531dda1.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/fd/efe744e8d05a950e9761b7124466c5ef20bf9c4456159966cf0895dd1fafcc.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/7e/ec8c949c75aa9aef2b69bafc731b81f224587d3c7e21b3ef7c0b30dc5a16b1.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/f0/c2fdd23df0d0a957a0e189483b2a3c33dfcd4ab747d9f74d078a6a50388969.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/5a/1245f4d7d26a6f4258872598a819f59cda5449244f4280ae6ac9c396ae2aa2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3f/811ac4761add48ad73a5ce7a4a0e545f31cea0ed3789f50031ae02ba26d188.filez HTTP/1.1" 200 -
machine #
machine # Installing… ███▍                  17%  1.3 MB/s127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/a1/b2250163fa220cd3081a8977b6cdf8095ad4f7dfa9aa9f02c5692684090263.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/07/31fb04b925bc77e4baa790686a663e3e22bde60e08ee0ef32316613629c446.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/cc/81773b7f1901411040e56476a01ffa3dd253bb72659ab73494edb7b10ab206.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/12/e64ce23c761b6d7b53c472ff196ce9367e59937ad8fc0e744d87fc631b5fd1.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/d5/c6a54a05dc28e75a00890fba727577297526fdacad49865122131ec6a0354f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/f5/571b72277bac26939e891625cb5183fe2388868446fbe1b9732f1c6b87bcb0.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/3d/eb40b44baea63f31230392696a04ff3427bbfc4552025af5e3c728ae2dc451.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/a3/295273378d5f298174390e45dc3af72dd8fe1e2890f9c59b1e8bbce7f495e6.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/02/8100735d73a065761a593104d1fd417cef7c4ffcc76fcf717b3fd129cbd7ce.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/92/3db595058b9cdb49613afb5cec4cbfd6523db96865576a0f5dbc3795d7e4d8.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/c4/f5e428363184848a6878e5fc3b999ba24fda002d8b13fb57fcfca82a9f1751.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/e0/8dc3a6b02be56fa280c62a451519f6c7af42ee8f6da1f76975cfb337163878.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/5e/ed46484858c19fe476cc6286a9141aa76ea1331f64a8177ee922ac6e2d65ec.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/64/c423873c95469cd9cd8ec035c0444efc97881618dd463485699c69599890b6.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:57] "GET /test-no-gpg/objects/b8/e3e0ee7f80be2967d8bcd032ad4afb3885bfdfc2b3694c05942719b1a6e344.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/e3/c10e34edb7e206282a92fb1aaa2da590540d3bc537849bb938803770cb8f78.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/0a/a8b725baf020eeea04c9646290c94d48ed93bb81c12e0a613aeac78e91ff4f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/c8/76683a8ae60bf07d0af76fdd1f4b8fa0baa29ec503add26630c4739be6894b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a8/da3bea1846dc8fc0057bf14e9035325ed738b34aca2a21fe6ffc08c585b37e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/f9/328a29f4943671a7a7a3960a2944b80d30a4a40992d3df3aede85e70330526.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/bd/85c37f66447b48cc2508d25debcd3637b1ab33363eb0054fee0128cd3fd725.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ae/1c503ff05eaabc867b258120002dce9d07916f2e05574f0ecb3608b58e974d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/b9/991f614a494e629a8bb086a429f6dc75e6603baf40672c9707586c3891bd2b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/d6/a686f7becc0f5e7aa4bb838e080e6302335f2ef8750684188c369f6951dc6d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/d2/f9682fc0e094ca0f29fa9c712152ddf7120d90a72312fc9d9298d49ca38d2f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/92/b86e898922a26d3fdbb53666a409eb154169fffcfae77df0fbd47a5fd73f42.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/30/922197a00e4adf6968e93297707cca4159474e67498656699e039fb83ddc1a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a9/3c6b8ff0328322773f5c92cc2d3bb7d6e0e57729799d43d7178bf0950a9f29.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/22/b0959ea994dff6d8c00a7ca9430ac17a2f9c309dee3b690eeefac1f54a1d03.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/7c/a8303a6c4f8c6bb11756be02d83ccdbc03d4abf3031eaa30c5e4d843acac69.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/4a/71622991ba473b1962c1fc1743abf27584579fd9703afe4489312db2b02d5c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/3a/4d456ec0117d7906f4a7c53d8ade563c2d9be915554920754b2a147b106012.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/c2/d75808f7f8a6c4834f7bbadadd9081303d72be99d3ab3a4f45506da62443ec.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/b2/81ec6b9c86d6d8581553d4dd50ccd372109a159a6e9ebf0cbb9c7c3fcdc96f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/2a/f2b3b2a7d3ba5b687b5592f244cce44183ab8fecceb1d2798ab9efd2fd7a35.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a1/66c355c3772fa20070180345447b60856ff18ca30e63131323a16135e78f22.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/4a/5d1df02d8f50139480c00a439c678f750b39cc48b875fa4258cef1a873a5d8.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/87/a9cbbaacce84b4f88ffa679928dad55c24bb25e8b7beec90a57875fd66de33.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/2a/6a324cbc6eaeed05601ae9ae02e63af0e0ce2a8c0234d23e1a11af057a5e8f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/25/e2a48e3db82d78104000b318080c2e35c4b5c287d57d926b560f2d945a8b8c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/32/17a5bce3798f120a48aba7bfc4e89031e5e4e488d0ec64a969be182afd7cee.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/e7/eec5c2b85b1f3d5c160272f3ff9662767d5a7c50a049c53b0b3f61d560a93a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/2a/a5cac8696050fc4b0e7223d88d1ecfde93c3bb2b3bf05bee5ebe4e4651c03f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/b4/dcd91d29c51982676a449712eb04ad476e99c066440e36e9689d7a3df19757.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/67/9540caa8293674abd480642dc8da7feb32030aed2d9210fd857c69d1a1deab.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/3a/4dc1fa929284af471f2a3ece5db7a2d0a491a4f82d20854e243d0d5278d858.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/e2/b6929221f698425cf3b84327e6457f626e310579ce98d926859dcc5414069c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/79/f8370e107ec4000296b2aa0f6ae20ee2f79e1578b3e19006b94a9d92db096b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/5e/f22ab79e2896b366652311f0666921d7ccd7543dc956d09b3d23bf04366d58.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/8c/d07b6ad3711798ff63d9f0dcc7dfb067519cf56f1b66d1e874c23de8fb548d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/5c/a5bd71ffeadd65045a965dc2eed3af6561a6775709300aff5d9b7feb3b4f41.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/9c/682253805963ebcd6b2b4ac7f3a532ecda67b0efd9a4f416e7110ef8ebd030.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/7f/2f95197ca0721e4aa79a909dc7f958aa806d34a549a15ddea67ce667edf89e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/3c/072e0e7f42c9c9f52b17322c0bbb8367b252ee8c2d141bf83c4f563dfd8f95.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/c9/75381996b5c104364701c09c2b2ee9b6c021ef07173faa946aabc2b71bbb8d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/4b/3851f5a597cb9333535d8b6199ae7acc04d9b782cacc08b7c4a62ece6a8519.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/26/ed899489fc021fbf7a3d3352d38486750d9e23f9deb03d7a5fb3e4e11e90dc.filez HTTP/1.1" 200 -
machine # Executing: flatpak/test-repo@collections-server-only.wrap.test
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/56/f423a48f29f58f3db44b566d9e0b9ed14909a989f84f15b474fde559c5218e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/c3/3a526c2157fe639baca3b12628b1257e7f15c560329b764a455e4c0bfaa9ed.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/c5/4ff40bce7004a1e3b7eba6a3cadbd7bc0f9133ee80d189640afcc3a6c08799.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/60/38db51b2ffcbb1f66c0b9e8870eed947f951cb592997b0fde8705497e548ac.filez HTTP/1.1" 200 -
machine #
machine # Installing… ███▊                  19%  1.4 MB/s127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/97/dc7c0d2ddb7142c6773fa2a58f11892bd3f4920d951cc708c7ae4255610e2d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ea/ee5a902eb48231451aa6588dbf6a313178f82ab0944619152de078b715bf19.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/b1/dd1fc4fa91459e4b88e1a54097dc33f5f911f0854db0bcb267caa22e9736e2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/16/f3371c8dc3f750fc5476500283ec90c8ac283ebaed0ea20d1450657fe061da.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ed/687a57236aef45a350cda09b5849cd543e37a96fbecb01185b01f02c9b39aa.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ed/f1cdf5150560a173d0719f29ce1c1c5719b6889a6703329219641057fb6ac2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/dd/5e7008c486f8e489257e1d24aeed54116e9d99843bedca4a249d783d7c76d1.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/16/fd1250ab1d39af8fecd0997d77a5f042e7ce73296cefb5d04244eed4725751.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/01/eb30cced7489813127a4f787fb3bb455b266e4a712740262bdd40486dab6df.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/d7/d2d9b8b3615419cbd75db8a7d42bd27b2e879382646f6d1234187d746945c6.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/8d/84dc0f7e22c9be2b3fad246e61ac8bbc429831fd2814cd26aa90815e1fc074.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/b1/309cabc863a9780f0721c48d1c4285ecbb1aba2ebd2eaa97ce973f02c8d6a7.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/24/30ffb61df18d9605eaa04b5651a72754931c993ee4a141e18d537ffae656bd.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/5a/a7e19bd175279e5206d41bd0d9ea21c58f088da478a647e2262442a91599ee.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/d3/b14e8c3aeea96c1186f8ba0746f8226f4162ae4ec725da3fc13889449a2867.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/3a/bc49086691e6b7412379c4f3e69fb413a11aabf6c46b5d408da5b2e6b45ebe.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/1b/b992fa07077937bedd62c3b6493fb43108a36789dae536bf9bfc019fc625c0.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/75/7efe20b0d797e4a9527efdff2dc2aa7e13581e5f58c976f40c5dc3901f8ce2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/3a/e3b5ba5b3dd4e94d9ddff15009812c0e7d336fb55b0635997d403cdc2dc86d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/7d/a154464146317ebd51b774ab2fe1c1278a421117813ba3d6dca9f8a4f1ee4d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/95/a329d8e01afb505c976eca11a33326c9ff7de552cb90974d31eb9a62a309ab.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a7/1555f5a8cae9df2712ac874d11723fda15770b4a977723526906e00f8dc9ba.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/51/60791fe2673971daa01169ca436588a204b91189e3f67c30e3d5f0c6b2bb35.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/52/3d6ed48ec83b07580ea1022a31578b6f9a91184afcd2b615a05bd1e62752cd.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/5c/a7629812797ff15b96f6d4edbc4b830f6ae9bfcff0bd80476c95d86903d475.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/bb/78b8d84e9eeda63cda15dce09c808496fdf301bab98303b73df89d77252552.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/8d/5ef2dd771eaedebb33f10fef81560153273ddb675bc0c97e93ad2838f7526a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/20/fd09d317eaa5d2dc1b5c48f63bc2e5a93720be5792a8103a0341306e93d4dd.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/fa/56ea67f19ea86a9ee851fe59d7601f96a0ee1ffc6b5b21304bc0a941539a87.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ca/04aaec75c09daa74b91d4a7eb9c3c420d8a7433a210cd41c50d7f380142645.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/1b/ca1e9a88cf3e6f16aadbbc4b35b8d8f2197e72146644c78debcbbddd8f593c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/e9/ddd709634c001e115fcd371368c205140a254e0495a6681df3068ce18f1255.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/78/8e1affa0dfb78a2ccfbde3667f504f104d6a261cea95efeba92f1df955782e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/15/94c52bb9da07b69d68b8af4a6b5c48afb769fb4d0004c46d3d740641ac889c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/71/61ed806891dbc6daf149f41d60d4c29ae63b44de789473f49fc25cab028516.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a8/3ed44879ce0405f50483892b12d3aed7700b065a3a2fe8401f3264fafbcf1f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/9f/ea62d29e2a570ac34d11a03ae1914945fec3cd781493781921f90a1481d44a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/b4/a353a567b94fc71c07f4728365117d5c07fc616930aa5fc65938ea5411eb17.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a0/286e15406e7ae3a35e570bafd890a2a04cfd0acc97c821fe1890fb231a57ec.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/18/4f207eab0219964b33f97fc10449fb045682e4d11cf4f619822335e21148b7.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/95/837ca541dba6ef041c30e16eba96a620ac2a6f895e6129482051e5662ecb0b.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/d2/1561a0a22213f5c5824b5c811e88573283682f4570ba305ea5f7fad224c6e7.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/6a/4ffd9115c231a69d33cac8a9ad4e011e6e53fcbf6c45a556373375c7a5577a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/f0/b787c9eff42984bcc03bef4fa656a46c2693938fa5978fb095ecd2b227d09e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/48/95044124730480a1b5b41ab587a955f05504a9378473768986d0ba09c605b2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ed/06df9dc42109c5ff77c8d96b256d5f573639890b362581989e71e500e1f380.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/7f/31b03e113d3cc83a7b0d5b807a2a9289bbafa861758e65d8e1623e38bf4504.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/b3/e40556a4f8ea84eea6bbbb70a98fa6f5ec3b811b3791801592d46675b76450.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/18/c916410163918669cc8ae1a2ea85b68d640e26894dd4b26ac161eaa313273a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/50/622ef822a9421bfd5e9a8ca6bc115771ce216bcf2018bf4320c2eea5ce48c3.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/6b/e6bc859b76fc9ab72a9af23a5da9cad36bfaa325c7b03fc8bcf654f0045893.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/22/1ecad071ac6b43d4cfce04b8f554d4faf97faebcd48d95343ea41610608689.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/0c/20f9c0eb6de4902b90bf2d9c92d82e5bc3c6a68b6fb026bfbb2939bf70a5f4.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/3c/999c29e40c93bdbbac08252cb01ec869fb7036ab7ce611e2278ff9e6e058b6.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/91/5d265284f053b2dab911e57757584126b14b46afd31c289db05ab9d63c3f09.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a1/a7bd97a811f92482a90a1675439ea6bb3e48d97ff652230bf164ddc4a7b778.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ff/a61dded7deb3fee72412670b7b94dac364ab784b6956e52f76a36cd683882d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/11/2a1a4e96801c752e92067a15520d9ab3f76e9975b4ab88d79ffc17f112c4dd.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/7a/9ca1d0e9e0b7951a66b3f99170702b33deff6245650c2470b00c3546bc54e1.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/75/dc993afb8eaad71fdfba410ac20512e4f4dfde6ad54fe236fd8fc856af0765.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/74/e23d22b8ecba13df47a9da65d7d949405a1d2b7e6a31b1c1762489627181fc.filez HTTP/1.1" 200 -
machine #
machine # Installing… ████                  20%  1.0 MB/s127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/25/1e1ed9e8ed907577150a78b5fec75301e6f6fbadab208ccd2b8e53f78f342d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/cc/2e36b55dea6a32fe7ae322ad9b5f8dcc519e6be0c2a923cefd730f098d35f7.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/17/d8efd70208086a60a14bb465fe91e0ee74de42c2b140610a581251619d4ca9.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/11/27471d4f4f6c5ba631d4bf10b6397ccb4c2559cc1caddb81e6854bd405b63c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ad/6afc9358c565c55ae12ab9a77cc58e18548f6c60807ce50138d33c281dffd0.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/79/92ae5b31f017b52ef87da6ea4d0c27a5ebaa21a26b226eadcfaa1ba3c38187.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a0/9d0446ee06eded020ba5994539aa40af2baeded3997154035d0f9abd18010a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/6d/084373b62baccc83a58a3fb79db09d1b9a8e1631332c104c1349e9a22510a1.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/d1/a38baf61ce5e6ca78f6e538c20d4a22cdc13d7233d23641968e5d45197556d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/c5/5be9b228be9af9c38fdab18e3a466ebddb860620d9089eccd3280a9afb933f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/e7/0a2840203929462b58fceab6974353b55bb29e26727dcefca76b858a7aaa1e.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/2f/0511e595a097ff5802b5c957a18aa5e93b2c9aba71d0dac0cd1a05e7f7bd64.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/53/88f5a8ad3b369c42f584d05bf1c72a933a3c7cbb79676a5197b3a4ed8e2764.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/10/1f48627523d4eb01ef9fe56818e5517e150f5c499fc3503db92f4d4ad391f2.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/29/a6bbe08180e36be0959eda96cacb0ff1cb35b9a542f88219dc4bbcd1437b28.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/24/1a6985f84ea13e3924f3274f42e9eb7f195962cfe4798dda32920a82df3930.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/0a/ff76f7b6b4f2541b085b32ed1e89b0734e108b72a384652f305921ba194045.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/18/b9a5f70e3152f9546e9eb7f259d86081d6c18c85868dc3ce200c8be9889beb.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/60/fd6f9c4b30c5cd4f10a7a3d79489851360fd95f107dd449d4c6353a387fe58.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/79/046b287a7b0c005233a93ff2b4f7798c46b8485a8143e1ec0b59172eab0ab3.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/0c/a1919bc967648ff40b59dd2d7aec6e5fb6e75a705560eff79c431a183fc925.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/23/d00f5d849ad9bdac84a278a85e057d1b3946ffce02dc781fe621b14c692dc3.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/2c/d05f8f35cbf4fdb7f3efa08df5a6d4e4cfe2239a38d7dada7f04b5fd3dec38.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/78/d496963af4eaeff869cd0d4b70bb6ebaff270955770c8b74e8ebaa027a057d.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/0e/3ff6859fe9504058491ca9990fb85197e96ee0c5012dc4e66c3aaf7d98eb1a.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/3f/0e63f13b13dc10dacc1128755c9bec83a0e7ebfa5f482a597f3db6894dd825.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/e5/8c57d99c541d1cda6345ac65261e4b86f9975befc9e0dd34baf412967d0e27.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/8c/3d1aa5a3226d934aeef009a0885461ff47a9014ce3b4c5cdbf17ec39ed3ee3.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/c3/435b5eb1dc3cedd58ed6d72c5164d6a6080ee3b5a1aca1b5e9927f5f392185.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/ee/efdfa7a4f5b5bf87b7a45e71ce44aac95ff159fcab5aac8ed40d2cc4be95c6.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/40/e692a47fdd3face649f914af71a0821d7c35ecc50bc13f360dae03db0a1dc7.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/c6/9c9a764ac95c74ace6626762d66e556677e9d7156d3900e29993037400a12c.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/74/5aa2c2fc28e074467cbbc3c4f6e53219efc6cd15823102d4c1f30e9795b8e8.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/61/6e45a1b3600d9b9508fc21af0ffbb5fb95e891b45ad5418f9a4cb269ede5e4.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/16/f519ac277848bf9947b7dbb73978cc729722a2e922ecaeb0554384859c80dc.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/96/377283263b646c9523ec65b00ba9e0b3bce3b58a9435d8acd518733f6b5683.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/13/a50ef830ca182affb805d9ba4b5fe39fbdef6443798e052b97a2beff473d98.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/f5/2223e943bedc9e4f287e50130a8659e5d19a2ea20dcc114ee46328a7100c98.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/0a/879bde64db35760603d206634281a52614d2a871361f4bd0cd06ef8cf75159.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/79/db17b1e7c2dff271be353e78c8fcc5d5fa939a795c02214f27a2186c4b5d31.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/b5/30ffe45b15adf602415dfceadf227c996367b3ea9afcad92242adade96b215.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/66/592f61a24443f09355ff0bd5c61a7c9f13a626f55622e51968ac683f70f5f7.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/8d/f89b232cede8c5fc8cf91dacd9b996bad24b6b8ee7bc7c0f54ba85c28e3bba.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/2e/29b311a09075ec5dc2280a7c2cdd5df4b001e269bdbee7f6aeaf8eecdb7f8f.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/7e/9e6faca125be2badd413110df6e6f7ae5639d1361ed87c29a1f83c5b649041.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/64/c41f1551666470553bb1099388be1ca951d1fc0304a8f68854904867e6dc53.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/db/54ea20939d3def8b519f184befbd0952fec3f0bd85391c1de013a203a0b0cd.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/7c/dc336e87ca6cc411aac67101ab1245eb003d181f197077387874d6b6a0fd52.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/a2/b1d77103fa3d1aed27fba12a6b70e161219262a6026910f3fc27c80172faaf.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/34/d7e26e6ca5d519b1d1b5de22641781b2f5ae5c508f23a742df2341a2c07904.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/cc/b60dffbcfcc4111d3d09549417583ebb11753464640c6eb1993a5ed96565d1.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/1e/709b40a2dc1963f9aaa07c1d60fb7bbd0e4e1c887d89dcf7592cfd524944a9.filez HTTP/1.1" 200 -
machine # 127.0.0.1 - - [09/Feb/2020 09:06:58] "GET /test-no-gpg/objects/5f/5de8ade3f90dfb85e9ec0291d943620a1951b5c73f4d52b79b0350085dcab6.filez HTTP/1.1" 200 -

```
