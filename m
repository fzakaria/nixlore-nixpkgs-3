From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS root pool import in initrd slow - 2 min 25 secs
Date: Thu, 19 Jul 2018 02:46:57 +0000
Message-ID: <43797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43797
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using Nixos-Unstable-Small and at first I thought it wouldn't boot anymore. However after talking with people in #nixos I tried to make it fail to shell. It was then that I noticed that it still works but It just took a very, very long time to import the zfs root pool. When I measured it on second boot the stop watch clocked at 2 min 25 seconds.

Here's a screenshot:

https://images.sjau.ch/img/93e0a6f1.jpg

### Steps to reproduce

Use this channel:

nix-channel --add https://nixos.org/channels/nixos-unstable-small nixos

Set to use latest kernel in the configuration.nix

boot.kernelPackages = pkgs.linuxPackages_latest;

Grub creates this entry:
```
menuentry "NixOS - Default" {
search --set=drive1 --fs-uuid 9bcbc94c-0cf5-4196-8743-30cff4da376a
  linux ($drive1)//kernels/lwba96yxwm7qf0b2mgw7vf7l6n4qz5nz-linux-4.17.6-bzImage systemConfig=/nix/store/iw2jh6cpnqn56cjf0g3a76b3g1xksfjr-nixos-system-subi-18.09pre146020.e8ec91bb595 init=/nix/store/iw2jh6cpnqn56cjf0g3a76b3g1xksfjr-nixos-system-subi-18.09pre146020.e8ec91bb595/init zfs.zfs_arc_max=6442450944 loglevel=4
  initrd ($drive1)//kernels/q9a10zflfpv2h4g5rq1xp0ji7bh31kin-initrd-initrd
}
```
Here's the dmesg output:
```
[    0.000000] Linux version 4.17.6 (nixbld@localhost) (gcc version 7.3.0 (GCC)) #1-NixOS SMP Wed Jul 11 14:31:35 UTC 2018
[    0.000000] Command line: BOOT_IMAGE=(hd0,msdos1)//kernels/lwba96yxwm7qf0b2mgw7vf7l6n4qz5nz-linux-4.17.6-bzImage systemConfig=/nix/store/iw2jh6cpnqn56cjf0g3a76b3g1xksfjr-nixos-system-subi-18.09pre146020.e8ec91bb595 init=/nix/store/iw2jh6cpnqn56cjf0g3a76b3g1xksfjr-nixos-system-subi-18.09pre146020.e8ec91bb595/init zfs.zfs_arc_max=6442450944 loglevel=4
[    0.000000] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
[    0.000000] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
[    0.000000] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
[    0.000000] x86/fpu: Supporting XSAVE feature 0x008: 'MPX bounds registers'
[    0.000000] x86/fpu: Supporting XSAVE feature 0x010: 'MPX CSR'
[    0.000000] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
[    0.000000] x86/fpu: xstate_offset[3]:  832, xstate_sizes[3]:   64
[    0.000000] x86/fpu: xstate_offset[4]:  896, xstate_sizes[4]:   64
[    0.000000] x86/fpu: Enabled xstate features 0x1f, context size is 960 bytes, using 'compacted' format.
[    0.000000] e820: BIOS-provided physical RAM map:
[    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009cfff] usable
[    0.000000] BIOS-e820: [mem 0x000000000009d000-0x000000000009ffff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000000e0000-0x00000000000fffff] reserved
[    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000009df83fff] usable
[    0.000000] BIOS-e820: [mem 0x000000009df84000-0x00000000b0e1afff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000b0e1b000-0x00000000b0e1bfff] ACPI NVS
[    0.000000] BIOS-e820: [mem 0x00000000b0e1c000-0x00000000bbe69fff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000bbe6a000-0x00000000bbe99fff] ACPI NVS
[    0.000000] BIOS-e820: [mem 0x00000000bbe9a000-0x00000000bbefefff] ACPI data
[    0.000000] BIOS-e820: [mem 0x00000000bbeff000-0x00000000bf7fffff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000f8000000-0x00000000fbffffff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000fd000000-0x00000000fe7fffff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000fec00000-0x00000000fec00fff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000fed00000-0x00000000fed00fff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000fed10000-0x00000000fed19fff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000fed84000-0x00000000fed84fff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000fee00000-0x00000000fee00fff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000ff000000-0x00000000ff000fff] reserved
[    0.000000] BIOS-e820: [mem 0x00000000ffa80000-0x00000000ffffffff] reserved
[    0.000000] BIOS-e820: [mem 0x0000000100000000-0x000000043f7fffff] usable
[    0.000000] NX (Execute Disable) protection: active
[    0.000000] SMBIOS 3.0 present.
[    0.000000] DMI: LENOVO 20H5007RMZ/20H5007RMZ, BIOS R0DET85W (1.85 ) 08/23/2017
[    0.000000] e820: update [mem 0x00000000-0x00000fff] usable ==> reserved
[    0.000000] e820: remove [mem 0x000a0000-0x000fffff] usable
[    0.000000] e820: last_pfn = 0x43f800 max_arch_pfn = 0x400000000
[    0.000000] MTRR default type: write-back
[    0.000000] MTRR fixed ranges enabled:
[    0.000000]   00000-9FFFF write-back
[    0.000000]   A0000-BFFFF uncachable
[    0.000000]   C0000-FFFFF write-protect
[    0.000000] MTRR variable ranges enabled:
[    0.000000]   0 base 00C0000000 mask 7FC0000000 uncachable
[    0.000000]   1 base 00BE000000 mask 7FFE000000 uncachable
[    0.000000]   2 base 00BD000000 mask 7FFF000000 uncachable
[    0.000000]   3 disabled
[    0.000000]   4 disabled
[    0.000000]   5 disabled
[    0.000000]   6 disabled
[    0.000000]   7 disabled
[    0.000000]   8 disabled
[    0.000000]   9 disabled
[    0.000000] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT  
[    0.000000] e820: last_pfn = 0x9df84 max_arch_pfn = 0x400000000
[    0.000000] Scanning 1 areas for low memory corruption
[    0.000000] Base memory trampoline at [        (ptrval)] 97000 size 24576
[    0.000000] Using GB pages for direct mapping
[    0.000000] BRK [0x3c95c6000, 0x3c95c6fff] PGTABLE
[    0.000000] BRK [0x3c95c7000, 0x3c95c7fff] PGTABLE
[    0.000000] BRK [0x3c95c8000, 0x3c95c8fff] PGTABLE
[    0.000000] BRK [0x3c95c9000, 0x3c95c9fff] PGTABLE
[    0.000000] BRK [0x3c95ca000, 0x3c95cafff] PGTABLE
[    0.000000] BRK [0x3c95cb000, 0x3c95cbfff] PGTABLE
[    0.000000] BRK [0x3c95cc000, 0x3c95ccfff] PGTABLE
[    0.000000] RAMDISK: [mem 0x365e1000-0x372e7fff]
[    0.000000] ACPI: Early table checksum verification disabled
[    0.000000] ACPI: RSDP 0x00000000000F0120 000024 (v02 LENOVO)
[    0.000000] ACPI: XSDT 0x00000000BBEFD0E8 0000C4 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: FACP 0x00000000BBEF7000 0000F4 (v05 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: DSDT 0x00000000BBEDF000 01316C (v02 LENOVO TP-R0D   00000850 INTL 20160422)
[    0.000000] ACPI: FACS 0x00000000BBE76000 000040
[    0.000000] ACPI: UEFI 0x00000000BBE8C000 000042 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: SSDT 0x00000000BBEF9000 003245 (v02 LENOVO SaSsdt   00003000 INTL 20160422)
[    0.000000] ACPI: SSDT 0x00000000BBEF8000 00075C (v02 LENOVO PerfTune 00001000 INTL 20160422)
[    0.000000] ACPI: HPET 0x00000000BBEF6000 000038 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: APIC 0x00000000BBEF5000 0000BC (v03 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: MCFG 0x00000000BBEF4000 00003C (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: ECDT 0x00000000BBEF3000 000052 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: SSDT 0x00000000BBEDC000 002DED (v01 LENOVO SataAhci 00001000 INTL 20160422)
[    0.000000] ACPI: BOOT 0x00000000BBEDB000 000028 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: BATB 0x00000000BBEDA000 00004A (v02 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: SLIC 0x00000000BBED9000 000176 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: SSDT 0x00000000BBED8000 000EE0 (v02 LENOVO CpuSsdt  00003000 INTL 20160422)
[    0.000000] ACPI: SSDT 0x00000000BBED7000 0004FC (v02 LENOVO CtdpB    00001000 INTL 20160422)
[    0.000000] ACPI: DBGP 0x00000000BBED6000 000034 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: DBG2 0x00000000BBED5000 000054 (v00 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: MSDM 0x00000000BBED4000 000055 (v03 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: DMAR 0x00000000BBED3000 0000A8 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: FPDT 0x00000000BBED2000 000044 (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: UEFI 0x00000000BBE74000 00013E (v01 LENOVO TP-R0D   00000850 PTEC 00000002)
[    0.000000] ACPI: Local APIC address 0xfee00000
[    0.000000] No NUMA configuration found
[    0.000000] Faking a node at [mem 0x0000000000000000-0x000000043f7fffff]
[    0.000000] NODE_DATA(0) allocated [mem 0x43f7fc000-0x43f7fffff]
[    0.000000] Zone ranges:
[    0.000000]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
[    0.000000]   DMA32    [mem 0x0000000001000000-0x00000000ffffffff]
[    0.000000]   Normal   [mem 0x0000000100000000-0x000000043f7fffff]
[    0.000000] Movable zone start for each node
[    0.000000] Early memory node ranges
[    0.000000]   node   0: [mem 0x0000000000001000-0x000000000009cfff]
[    0.000000]   node   0: [mem 0x0000000000100000-0x000000009df83fff]
[    0.000000]   node   0: [mem 0x0000000100000000-0x000000043f7fffff]
[    0.000000] Initmem setup node 0 [mem 0x0000000000001000-0x000000043f7fffff]
[    0.000000] On node 0 totalpages: 4052768
[    0.000000]   DMA zone: 64 pages used for memmap
[    0.000000]   DMA zone: 21 pages reserved
[    0.000000]   DMA zone: 3996 pages, LIFO batch:0
[    0.000000]   DMA32 zone: 10047 pages used for memmap
[    0.000000]   DMA32 zone: 642948 pages, LIFO batch:31
[    0.000000]   Normal zone: 53216 pages used for memmap
[    0.000000]   Normal zone: 3405824 pages, LIFO batch:31
[    0.000000] Reserved but unavailable: 8416 pages
[    0.000000] Reserving Intel graphics memory at [mem 0xbd800000-0xbf7fffff]
[    0.000000] ACPI: PM-Timer IO Port: 0x1808
[    0.000000] ACPI: Local APIC address 0xfee00000
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x01] high edge lint[0x1])
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x02] high edge lint[0x1])
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x03] high edge lint[0x1])
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x04] high edge lint[0x1])
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x05] high edge lint[0x1])
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x06] high edge lint[0x1])
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x07] high edge lint[0x1])
[    0.000000] ACPI: LAPIC_NMI (acpi_id[0x08] high edge lint[0x1])
[    0.000000] IOAPIC[0]: apic_id 2, version 32, address 0xfec00000, GSI 0-119
[    0.000000] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
[    0.000000] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
[    0.000000] ACPI: IRQ0 used by override.
[    0.000000] ACPI: IRQ9 used by override.
[    0.000000] Using ACPI (MADT) for SMP configuration information
[    0.000000] ACPI: HPET id: 0x8086a201 base: 0xfed00000
[    0.000000] smpboot: Allowing 4 CPUs, 0 hotplug CPUs
[    0.000000] PM: Registered nosave memory: [mem 0x00000000-0x00000fff]
[    0.000000] PM: Registered nosave memory: [mem 0x0009d000-0x0009ffff]
[    0.000000] PM: Registered nosave memory: [mem 0x000a0000-0x000dffff]
[    0.000000] PM: Registered nosave memory: [mem 0x000e0000-0x000fffff]
[    0.000000] PM: Registered nosave memory: [mem 0x9df84000-0xb0e1afff]
[    0.000000] PM: Registered nosave memory: [mem 0xb0e1b000-0xb0e1bfff]
[    0.000000] PM: Registered nosave memory: [mem 0xb0e1c000-0xbbe69fff]
[    0.000000] PM: Registered nosave memory: [mem 0xbbe6a000-0xbbe99fff]
[    0.000000] PM: Registered nosave memory: [mem 0xbbe9a000-0xbbefefff]
[    0.000000] PM: Registered nosave memory: [mem 0xbbeff000-0xbf7fffff]
[    0.000000] PM: Registered nosave memory: [mem 0xbf800000-0xf7ffffff]
[    0.000000] PM: Registered nosave memory: [mem 0xf8000000-0xfbffffff]
[    0.000000] PM: Registered nosave memory: [mem 0xfc000000-0xfcffffff]
[    0.000000] PM: Registered nosave memory: [mem 0xfd000000-0xfe7fffff]
[    0.000000] PM: Registered nosave memory: [mem 0xfe800000-0xfebfffff]
[    0.000000] PM: Registered nosave memory: [mem 0xfec00000-0xfec00fff]
[    0.000000] PM: Registered nosave memory: [mem 0xfec01000-0xfecfffff]
[    0.000000] PM: Registered nosave memory: [mem 0xfed00000-0xfed00fff]
[    0.000000] PM: Registered nosave memory: [mem 0xfed01000-0xfed0ffff]
[    0.000000] PM: Registered nosave memory: [mem 0xfed10000-0xfed19fff]
[    0.000000] PM: Registered nosave memory: [mem 0xfed1a000-0xfed83fff]
[    0.000000] PM: Registered nosave memory: [mem 0xfed84000-0xfed84fff]
[    0.000000] PM: Registered nosave memory: [mem 0xfed85000-0xfedfffff]
[    0.000000] PM: Registered nosave memory: [mem 0xfee00000-0xfee00fff]
[    0.000000] PM: Registered nosave memory: [mem 0xfee01000-0xfeffffff]
[    0.000000] PM: Registered nosave memory: [mem 0xff000000-0xff000fff]
[    0.000000] PM: Registered nosave memory: [mem 0xff001000-0xffa7ffff]
[    0.000000] PM: Registered nosave memory: [mem 0xffa80000-0xffffffff]
[    0.000000] e820: [mem 0xbf800000-0xf7ffffff] available for PCI devices
[    0.000000] Booting paravirtualized kernel on bare hardware
[    0.000000] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
[    0.000000] random: get_random_bytes called from start_kernel+0x84/0x4a6 with crng_init=0
[    0.000000] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:4 nr_node_ids:1
[    0.000000] percpu: Embedded 44 pages/cpu @        (ptrval) s140376 r8192 d31656 u524288
[    0.000000] pcpu-alloc: s140376 r8192 d31656 u524288 alloc=1*2097152
[    0.000000] pcpu-alloc: [0] 0 1 2 3 
[    0.000000] Built 1 zonelists, mobility grouping on.  Total pages: 3989420
[    0.000000] Policy zone: Normal
[    0.000000] Kernel command line: BOOT_IMAGE=(hd0,msdos1)//kernels/lwba96yxwm7qf0b2mgw7vf7l6n4qz5nz-linux-4.17.6-bzImage systemConfig=/nix/store/iw2jh6cpnqn56cjf0g3a76b3g1xksfjr-nixos-system-subi-18.09pre146020.e8ec91bb595 init=/nix/store/iw2jh6cpnqn56cjf0g3a76b3g1xksfjr-nixos-system-subi-18.09pre146020.e8ec91bb595/init zfs.zfs_arc_max=6442450944 loglevel=4
[    0.000000] Calgary: detecting Calgary via BIOS EBDA area
[    0.000000] Calgary: Unable to locate Rio Grande table in EBDA - bailing!
[    0.000000] Memory: 15858716K/16211072K available (8204K kernel code, 1106K rwdata, 1964K rodata, 1448K init, 620K bss, 352356K reserved, 0K cma-reserved)
[    0.000000] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=4, Nodes=1
[    0.000000] Kernel/User page tables isolation: enabled
[    0.000000] ftrace: allocating 27636 entries in 108 pages
[    0.000000] Hierarchical RCU implementation.
[    0.000000] 	RCU event tracing is enabled.
[    0.000000] 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=4.
[    0.000000] RCU: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=4
[    0.000000] NR_IRQS: 24832, nr_irqs: 1024, preallocated irqs: 16
[    0.000000] Console: colour VGA+ 80x25
[    0.000000] console [tty0] enabled
[    0.000000] ACPI: Core revision 20180313
[    0.000000] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 79635855245 ns
[    0.000000] hpet clockevent registered
[    0.001000] APIC: Switch to symmetric I/O mode setup
[    0.001000] DMAR: Host address width 39
[    0.001000] DMAR: DRHD base: 0x000000fed90000 flags: 0x0
[    0.001000] DMAR: dmar0: reg_base_addr fed90000 ver 1:0 cap 1c0000c40660462 ecap 19e2ff0505e
[    0.001000] DMAR: DRHD base: 0x000000fed91000 flags: 0x1
[    0.001000] DMAR: dmar1: reg_base_addr fed91000 ver 1:0 cap d2008c40660462 ecap f050da
[    0.001000] DMAR: RMRR base: 0x000000bbe02000 end: 0x000000bbe21fff
[    0.001000] DMAR: RMRR base: 0x000000bd000000 end: 0x000000bf7fffff
[    0.001000] DMAR-IR: IOAPIC id 2 under DRHD base  0xfed91000 IOMMU 1
[    0.001000] DMAR-IR: HPET id 0 under DRHD base 0xfed91000
[    0.001000] DMAR-IR: Queued invalidation will be enabled to support x2apic and Intr-remapping.
[    0.002000] DMAR-IR: Enabled IRQ remapping in x2apic mode
[    0.002000] x2apic enabled
[    0.002000] Switched APIC routing to cluster x2apic.
[    0.006000] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
[    0.011000] tsc: Detected 2700.000 MHz processor
[    0.011000] tsc: Detected 2712.000 MHz TSC
[    0.011000] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2717868ea45, max_idle_ns: 440795316085 ns
[    0.011000] Calibrating delay loop (skipped), value calculated using timer frequency.. 5424.00 BogoMIPS (lpj=2712000)
[    0.011000] pid_max: default: 32768 minimum: 301
[    0.011000] Security Framework initialized
[    0.011000] Yama: becoming mindful.
[    0.011000] AppArmor: AppArmor initialized
[    0.012407] Dentry cache hash table entries: 2097152 (order: 12, 16777216 bytes)
[    0.013099] Inode-cache hash table entries: 1048576 (order: 11, 8388608 bytes)
[    0.013124] Mount-cache hash table entries: 32768 (order: 6, 262144 bytes)
[    0.013146] Mountpoint-cache hash table entries: 32768 (order: 6, 262144 bytes)
[    0.013272] CPU: Physical Processor ID: 0
[    0.013272] CPU: Processor Core ID: 0
[    0.013276] ENERGY_PERF_BIAS: Set to 'normal', was 'performance'
[    0.013277] ENERGY_PERF_BIAS: View and update with x86_energy_perf_policy(8)
[    0.013281] mce: CPU supports 8 MCE banks
[    0.013288] CPU0: Thermal monitoring enabled (TM1)
[    0.013299] process: using mwait in idle threads
[    0.013301] Last level iTLB entries: 4KB 64, 2MB 8, 4MB 8
[    0.013302] Last level dTLB entries: 4KB 64, 2MB 0, 4MB 0, 1GB 4
[    0.013303] Spectre V2 : Mitigation: Full generic retpoline
[    0.013303] Spectre V2 : Spectre v2 mitigation: Filling RSB on context switch
[    0.013304] Speculative Store Bypass: Vulnerable
[    0.017736] Freeing SMP alternatives memory: 24K
[    0.019044] TSC deadline timer enabled
[    0.019048] smpboot: CPU0: Intel(R) Core(TM) i5-7200U CPU @ 2.50GHz (family: 0x6, model: 0x8e, stepping: 0x9)
[    0.019097] Performance Events: PEBS fmt3+, Skylake events, 32-deep LBR, full-width counters, Intel PMU driver.
[    0.019120] ... version:                4
[    0.019120] ... bit width:              48
[    0.019121] ... generic registers:      4
[    0.019121] ... value mask:             0000ffffffffffff
[    0.019122] ... max period:             00007fffffffffff
[    0.019122] ... fixed-purpose events:   3
[    0.019122] ... event mask:             000000070000000f
[    0.019149] Hierarchical SRCU implementation.
[    0.019410] smp: Bringing up secondary CPUs ...
[    0.019451] x86: Booting SMP configuration:
[    0.019452] .... node  #0, CPUs:      #1 #2 #3
[    0.020342] smp: Brought up 1 node, 4 CPUs
[    0.020342] smpboot: Max logical packages: 1
[    0.020342] smpboot: Total of 4 processors activated (21696.00 BogoMIPS)
[    0.021251] devtmpfs: initialized
[    0.021251] PM: Registering ACPI NVS region [mem 0xb0e1b000-0xb0e1bfff] (4096 bytes)
[    0.021251] PM: Registering ACPI NVS region [mem 0xbbe6a000-0xbbe99fff] (196608 bytes)
[    0.021251] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
[    0.021251] futex hash table entries: 1024 (order: 4, 65536 bytes)
[    0.021251] pinctrl core: initialized pinctrl subsystem
[    0.021251] NET: Registered protocol family 16
[    0.021251] audit: initializing netlink subsys (disabled)
[    0.021251] audit: type=2000 audit(1532024786.021:1): state=initialized audit_enabled=0 res=1
[    0.021251] cpuidle: using governor menu
[    0.021251] Simple Boot Flag at 0x47 set to 0x1
[    0.021251] ACPI FADT declares the system doesn't support PCIe ASPM, so disable it
[    0.021251] ACPI: bus type PCI registered
[    0.021251] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
[    0.021251] PCI: MMCONFIG for domain 0000 [bus 00-3f] at [mem 0xf8000000-0xfbffffff] (base 0xf8000000)
[    0.021251] PCI: MMCONFIG at [mem 0xf8000000-0xfbffffff] reserved in E820
[    0.021251] PCI: Using configuration type 1 for base access
[    0.022374] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages
[    0.022374] ACPI: Added _OSI(Module Device)
[    0.022374] ACPI: Added _OSI(Processor Device)
[    0.022374] ACPI: Added _OSI(3.0 _SCP Extensions)
[    0.022374] ACPI: Added _OSI(Processor Aggregator Device)
[    0.022374] ACPI: Added _OSI(Linux-Dell-Video)
[    0.022374] ACPI: EC: EC started
[    0.022374] ACPI: EC: interrupt blocked
[    0.022374] ACPI: \: Used as first EC
[    0.022374] ACPI: \: GPE=0x20, EC_CMD/EC_SC=0x66, EC_DATA=0x62
[    0.022374] ACPI: \: Used as boot ECDT EC to handle transactions
[    0.043162] ACPI: 6 ACPI AML tables successfully acquired and loaded
[    0.044767] ACPI: [Firmware Bug]: BIOS _OSI(Linux) query ignored
[    0.064821] ACPI: Dynamic OEM Table Load:
[    0.064830] ACPI: SSDT 0xFFFF9BF0AF09D000 00084F (v02 PmRef  Cpu0Ist  00003000 INTL 20160422)
[    0.065150] ACPI: \_PR_.CPU0: _OSC native thermal LVT Acked
[    0.065721] ACPI: Dynamic OEM Table Load:
[    0.065725] ACPI: SSDT 0xFFFF9BF0AD2EE000 000400 (v02 PmRef  Cpu0Cst  00003001 INTL 20160422)
[    0.066349] ACPI: Dynamic OEM Table Load:
[    0.066353] ACPI: SSDT 0xFFFF9BF0AD2C3000 00065C (v02 PmRef  ApIst    00003000 INTL 20160422)
[    0.066798] ACPI: Dynamic OEM Table Load:
[    0.066801] ACPI: SSDT 0xFFFF9BF0AD2EAE00 00018A (v02 PmRef  ApCst    00003000 INTL 20160422)
[    0.067880] ACPI: Interpreter enabled
[    0.067913] ACPI: (supports S0 S3 S4 S5)
[    0.067913] ACPI: Using IOAPIC for interrupt routing
[    0.067931] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
[    0.068074] ACPI: Enabled 6 GPEs in block 00 to 7F
[    0.078066] ACPI: Power Resource [PUBS] (on)
[    0.084943] ACPI: Power Resource [WRST] (on)
[    0.102700] ACPI: PCI Interrupt Link [LNKA] (IRQs 3 4 5 6 7 9 10 *11)
[    0.102767] ACPI: PCI Interrupt Link [LNKB] (IRQs 3 4 5 6 7 9 *10 11)
[    0.102832] ACPI: PCI Interrupt Link [LNKC] (IRQs 3 4 5 6 7 9 10 *11)
[    0.102898] ACPI: PCI Interrupt Link [LNKD] (IRQs 3 4 5 6 7 9 10 *11)
[    0.102972] ACPI: PCI Interrupt Link [LNKE] (IRQs 3 4 5 6 7 9 10 *11)
[    0.103030] ACPI: PCI Interrupt Link [LNKF] (IRQs 3 4 5 6 7 9 10 *11)
[    0.103086] ACPI: PCI Interrupt Link [LNKG] (IRQs 3 4 5 6 7 9 10 *11)
[    0.103143] ACPI: PCI Interrupt Link [LNKH] (IRQs 3 4 5 6 7 9 10 *11)
[    0.103211] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-3f])
[    0.103214] acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI]
[    0.103278] acpi PNP0A08:00: _OSC: platform does not support [PCIeCapability]
[    0.103305] acpi PNP0A08:00: _OSC: not requesting control; platform does not support [PCIeCapability]
[    0.103307] acpi PNP0A08:00: _OSC: OS requested [PCIeHotplug PME AER PCIeCapability]
[    0.103308] acpi PNP0A08:00: _OSC: platform willing to grant [PCIeHotplug PME AER]
[    0.103309] acpi PNP0A08:00: _OSC failed (AE_SUPPORT); disabling ASPM
[    0.103656] PCI host bridge to bus 0000:00
[    0.103658] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
[    0.103659] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
[    0.103660] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
[    0.103662] pci_bus 0000:00: root bus resource [mem 0xbf800000-0xfeafffff window]
[    0.103663] pci_bus 0000:00: root bus resource [bus 00-3f]
[    0.103670] pci 0000:00:00.0: [8086:5904] type 00 class 0x060000
[    0.103963] pci 0000:00:02.0: [8086:5916] type 00 class 0x030000
[    0.103972] pci 0000:00:02.0: reg 0x10: [mem 0xe0000000-0xe0ffffff 64bit]
[    0.103977] pci 0000:00:02.0: reg 0x18: [mem 0xc0000000-0xdfffffff 64bit pref]
[    0.103981] pci 0000:00:02.0: reg 0x20: [io  0xe000-0xe03f]
[    0.104339] pci 0000:00:14.0: [8086:9d2f] type 00 class 0x0c0330
[    0.104361] pci 0000:00:14.0: reg 0x10: [mem 0xe1300000-0xe130ffff 64bit]
[    0.104427] pci 0000:00:14.0: PME# supported from D3hot D3cold
[    0.104771] pci 0000:00:14.2: [8086:9d31] type 00 class 0x118000
[    0.104791] pci 0000:00:14.2: reg 0x10: [mem 0xe132a000-0xe132afff 64bit]
[    0.105131] pci 0000:00:16.0: [8086:9d3a] type 00 class 0x078000
[    0.105148] pci 0000:00:16.0: reg 0x10: [mem 0xe132b000-0xe132bfff 64bit]
[    0.105197] pci 0000:00:16.0: PME# supported from D3hot
[    0.105522] pci 0000:00:17.0: [8086:9d03] type 00 class 0x010601
[    0.105538] pci 0000:00:17.0: reg 0x10: [mem 0xe1328000-0xe1329fff]
[    0.105544] pci 0000:00:17.0: reg 0x14: [mem 0xe132e000-0xe132e0ff]
[    0.105551] pci 0000:00:17.0: reg 0x18: [io  0xe080-0xe087]
[    0.105557] pci 0000:00:17.0: reg 0x1c: [io  0xe088-0xe08b]
[    0.105564] pci 0000:00:17.0: reg 0x20: [io  0xe060-0xe07f]
[    0.105571] pci 0000:00:17.0: reg 0x24: [mem 0xe132c000-0xe132c7ff]
[    0.105610] pci 0000:00:17.0: PME# supported from D3hot
[    0.105935] pci 0000:00:1c.0: [8086:9d10] type 01 class 0x060400
[    0.106001] pci 0000:00:1c.0: PME# supported from D0 D3hot D3cold
[    0.106329] pci 0000:00:1c.4: [8086:9d14] type 01 class 0x060400
[    0.106404] pci 0000:00:1c.4: PME# supported from D0 D3hot D3cold
[    0.106734] pci 0000:00:1d.0: [8086:9d18] type 01 class 0x060400
[    0.106794] pci 0000:00:1d.0: PME# supported from D0 D3hot D3cold
[    0.107111] pci 0000:00:1d.2: [8086:9d1a] type 01 class 0x060400
[    0.107175] pci 0000:00:1d.2: PME# supported from D0 D3hot D3cold
[    0.107491] pci 0000:00:1d.3: [8086:9d1b] type 01 class 0x060400
[    0.107558] pci 0000:00:1d.3: PME# supported from D0 D3hot D3cold
[    0.107894] pci 0000:00:1f.0: [8086:9d58] type 00 class 0x060100
[    0.108298] pci 0000:00:1f.2: [8086:9d21] type 00 class 0x058000
[    0.108313] pci 0000:00:1f.2: reg 0x10: [mem 0xe1324000-0xe1327fff]
[    0.108650] pci 0000:00:1f.3: [8086:9d71] type 00 class 0x040300
[    0.108678] pci 0000:00:1f.3: reg 0x10: [mem 0xe1320000-0xe1323fff 64bit]
[    0.108709] pci 0000:00:1f.3: reg 0x20: [mem 0xe1310000-0xe131ffff 64bit]
[    0.108757] pci 0000:00:1f.3: PME# supported from D3hot D3cold
[    0.109062] pci 0000:00:1f.4: [8086:9d23] type 00 class 0x0c0500
[    0.109121] pci 0000:00:1f.4: reg 0x10: [mem 0xe132d000-0xe132d0ff 64bit]
[    0.109190] pci 0000:00:1f.4: reg 0x20: [io  0xefa0-0xefbf]
[    0.109571] pci 0000:00:1c.0: PCI bridge to [bus 01]
[    0.109706] pci 0000:02:00.0: [1217:8621] type 00 class 0x080501
[    0.109739] pci 0000:02:00.0: reg 0x10: [mem 0xe1201000-0xe1201fff]
[    0.109751] pci 0000:02:00.0: reg 0x14: [mem 0xe1200000-0xe12007ff]
[    0.109894] pci 0000:02:00.0: PME# supported from D3hot D3cold
[    0.112140] pci 0000:00:1c.4: PCI bridge to [bus 02]
[    0.112144] pci 0000:00:1c.4:   bridge window [mem 0xe1200000-0xe12fffff]
[    0.112177] pci 0000:00:1d.0: PCI bridge to [bus 03]
[    0.112238] pci 0000:04:00.0: [10ec:8168] type 00 class 0x020000
[    0.112272] pci 0000:04:00.0: reg 0x10: [io  0xd000-0xd0ff]
[    0.112299] pci 0000:04:00.0: reg 0x18: [mem 0xe1104000-0xe1104fff 64bit]
[    0.112319] pci 0000:04:00.0: reg 0x20: [mem 0xe1100000-0xe1103fff 64bit]
[    0.112428] pci 0000:04:00.0: supports D1 D2
[    0.112429] pci 0000:04:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    0.112573] pci 0000:00:1d.2: PCI bridge to [bus 04]
[    0.112575] pci 0000:00:1d.2:   bridge window [io  0xd000-0xdfff]
[    0.112577] pci 0000:00:1d.2:   bridge window [mem 0xe1100000-0xe11fffff]
[    0.112934] pci 0000:05:00.0: [8086:24fd] type 00 class 0x028000
[    0.113078] pci 0000:05:00.0: reg 0x10: [mem 0xe1000000-0xe1001fff 64bit]
[    0.113362] pci 0000:05:00.0: PME# supported from D0 D3hot D3cold
[    0.113979] pci 0000:00:1d.3: PCI bridge to [bus 05]
[    0.113983] pci 0000:00:1d.3:   bridge window [mem 0xe1000000-0xe10fffff]
[    0.116492] ACPI: EC: interrupt unblocked
[    0.116528] ACPI: EC: event unblocked
[    0.116544] ACPI: \_SB_.PCI0.LPC_.EC__: GPE=0x20, EC_CMD/EC_SC=0x66, EC_DATA=0x62
[    0.116545] ACPI: \_SB_.PCI0.LPC_.EC__: Used as boot DSDT EC to handle transactions and events
[    0.116594] pci 0000:00:02.0: vgaarb: setting as boot VGA device
[    0.116594] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
[    0.116594] pci 0000:00:02.0: vgaarb: bridge control possible
[    0.116594] vgaarb: loaded
[    0.116594] PCI: Using ACPI for IRQ routing
[    0.122281] PCI: pci_cache_line_size set to 64 bytes
[    0.123009] e820: reserve RAM buffer [mem 0x0009d000-0x0009ffff]
[    0.123010] e820: reserve RAM buffer [mem 0x9df84000-0x9fffffff]
[    0.123011] e820: reserve RAM buffer [mem 0x43f800000-0x43fffffff]
[    0.123070] NetLabel: Initializing
[    0.123070] NetLabel:  domain hash size = 128
[    0.123071] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
[    0.123080] NetLabel:  unlabeled traffic allowed by default
[    0.123082] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0, 0, 0, 0, 0, 0
[    0.123082] hpet0: 8 comparators, 64-bit 24.000000 MHz counter
[    0.126011] clocksource: Switched to clocksource tsc-early
[    0.132015] VFS: Disk quotas dquot_6.6.0
[    0.132024] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
[    0.132084] AppArmor: AppArmor Filesystem Enabled
[    0.132093] pnp: PnP ACPI init
[    0.132363] system 00:00: [mem 0x00000000-0x0009ffff] could not be reserved
[    0.132365] system 00:00: [mem 0x000c0000-0x000c3fff] could not be reserved
[    0.132366] system 00:00: [mem 0x000c4000-0x000c7fff] could not be reserved
[    0.132367] system 00:00: [mem 0x000c8000-0x000cbfff] could not be reserved
[    0.132368] system 00:00: [mem 0x000cc000-0x000cffff] could not be reserved
[    0.132369] system 00:00: [mem 0x000d0000-0x000d3fff] has been reserved
[    0.132370] system 00:00: [mem 0x000d4000-0x000d7fff] has been reserved
[    0.132372] system 00:00: [mem 0x000d8000-0x000dbfff] has been reserved
[    0.132373] system 00:00: [mem 0x000dc000-0x000dffff] has been reserved
[    0.132374] system 00:00: [mem 0x000e0000-0x000e3fff] could not be reserved
[    0.132375] system 00:00: [mem 0x000e4000-0x000e7fff] could not be reserved
[    0.132376] system 00:00: [mem 0x000e8000-0x000ebfff] could not be reserved
[    0.132377] system 00:00: [mem 0x000ec000-0x000effff] could not be reserved
[    0.132378] system 00:00: [mem 0x000f0000-0x000fffff] could not be reserved
[    0.132379] system 00:00: [mem 0x00100000-0xbf7fffff] could not be reserved
[    0.132380] system 00:00: [mem 0xfec00000-0xfed3ffff] could not be reserved
[    0.132382] system 00:00: [mem 0xfed4c000-0xffffffff] could not be reserved
[    0.132385] system 00:00: Plug and Play ACPI device, IDs PNP0c01 (active)
[    0.132460] system 00:01: [io  0x1800-0x189f] has been reserved
[    0.132461] system 00:01: [io  0x1600-0x167f] has been reserved
[    0.132462] system 00:01: [mem 0xf8000000-0xfbffffff] has been reserved
[    0.132464] system 00:01: [mem 0xfed10000-0xfed17fff] has been reserved
[    0.132465] system 00:01: [mem 0xfed18000-0xfed18fff] has been reserved
[    0.132466] system 00:01: [mem 0xfed19000-0xfed19fff] has been reserved
[    0.132467] system 00:01: [mem 0xfeb00000-0xfebfffff] has been reserved
[    0.132468] system 00:01: [mem 0xfed20000-0xfed3ffff] has been reserved
[    0.132469] system 00:01: [mem 0xfed90000-0xfed93fff] could not be reserved
[    0.132470] system 00:01: [mem 0xf7fe0000-0xf7ffffff] has been reserved
[    0.132473] system 00:01: Plug and Play ACPI device, IDs PNP0c02 (active)
[    0.132518] pnp 00:02: Plug and Play ACPI device, IDs PNP0b00 (active)
[    0.132530] pnp 00:03: Plug and Play ACPI device, IDs LEN0071 PNP0303 (active)
[    0.132541] pnp 00:04: Plug and Play ACPI device, IDs LEN2043 PNP0f13 (active)
[    0.132563] system 00:05: [io  0x1854-0x1857] has been reserved
[    0.132566] system 00:05: Plug and Play ACPI device, IDs INT3f0d PNP0c02 (active)
[    0.133455] system 00:06: [mem 0xfd000000-0xfdabffff] has been reserved
[    0.133456] system 00:06: [mem 0xfdad0000-0xfdadffff] has been reserved
[    0.133457] system 00:06: [mem 0xfdb00000-0xfdffffff] has been reserved
[    0.133459] system 00:06: [mem 0xfe000000-0xfe01ffff] has been reserved
[    0.133460] system 00:06: [mem 0xfe036000-0xfe03bfff] has been reserved
[    0.133461] system 00:06: [mem 0xfe03d000-0xfe3fffff] has been reserved
[    0.133462] system 00:06: [mem 0xfe410000-0xfe7fffff] has been reserved
[    0.133465] system 00:06: Plug and Play ACPI device, IDs PNP0c02 (active)
[    0.133657] system 00:07: [io  0xff00-0xfffe] has been reserved
[    0.133659] system 00:07: Plug and Play ACPI device, IDs PNP0c02 (active)
[    0.133698] pnp: PnP ACPI: found 8 devices
[    0.138964] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
[    0.138973] pci 0000:00:1c.0: bridge window [io  0x1000-0x0fff] to [bus 01] add_size 1000
[    0.138975] pci 0000:00:1c.0: bridge window [mem 0x00100000-0x000fffff 64bit pref] to [bus 01] add_size 200000 add_align 100000
[    0.138976] pci 0000:00:1c.0: bridge window [mem 0x00100000-0x000fffff] to [bus 01] add_size 200000 add_align 100000
[    0.139002] pci 0000:00:1c.0: BAR 14: assigned [mem 0xbf800000-0xbf9fffff]
[    0.139006] pci 0000:00:1c.0: BAR 15: assigned [mem 0xbfa00000-0xbfbfffff 64bit pref]
[    0.139008] pci 0000:00:1c.0: BAR 13: assigned [io  0x2000-0x2fff]
[    0.139009] pci 0000:00:1c.0: PCI bridge to [bus 01]
[    0.139011] pci 0000:00:1c.0:   bridge window [io  0x2000-0x2fff]
[    0.139015] pci 0000:00:1c.0:   bridge window [mem 0xbf800000-0xbf9fffff]
[    0.139017] pci 0000:00:1c.0:   bridge window [mem 0xbfa00000-0xbfbfffff 64bit pref]
[    0.139022] pci 0000:00:1c.4: PCI bridge to [bus 02]
[    0.139026] pci 0000:00:1c.4:   bridge window [mem 0xe1200000-0xe12fffff]
[    0.139032] pci 0000:00:1d.0: PCI bridge to [bus 03]
[    0.139040] pci 0000:00:1d.2: PCI bridge to [bus 04]
[    0.139042] pci 0000:00:1d.2:   bridge window [io  0xd000-0xdfff]
[    0.139045] pci 0000:00:1d.2:   bridge window [mem 0xe1100000-0xe11fffff]
[    0.139050] pci 0000:00:1d.3: PCI bridge to [bus 05]
[    0.139053] pci 0000:00:1d.3:   bridge window [mem 0xe1000000-0xe10fffff]
[    0.139059] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
[    0.139060] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
[    0.139061] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
[    0.139062] pci_bus 0000:00: resource 7 [mem 0xbf800000-0xfeafffff window]
[    0.139063] pci_bus 0000:01: resource 0 [io  0x2000-0x2fff]
[    0.139064] pci_bus 0000:01: resource 1 [mem 0xbf800000-0xbf9fffff]
[    0.139065] pci_bus 0000:01: resource 2 [mem 0xbfa00000-0xbfbfffff 64bit pref]
[    0.139066] pci_bus 0000:02: resource 1 [mem 0xe1200000-0xe12fffff]
[    0.139067] pci_bus 0000:04: resource 0 [io  0xd000-0xdfff]
[    0.139068] pci_bus 0000:04: resource 1 [mem 0xe1100000-0xe11fffff]
[    0.139069] pci_bus 0000:05: resource 1 [mem 0xe1000000-0xe10fffff]
[    0.139129] NET: Registered protocol family 2
[    0.139213] tcp_listen_portaddr_hash hash table entries: 8192 (order: 5, 131072 bytes)
[    0.139244] TCP established hash table entries: 131072 (order: 8, 1048576 bytes)
[    0.139366] TCP bind hash table entries: 65536 (order: 8, 1048576 bytes)
[    0.139438] TCP: Hash tables configured (established 131072 bind 65536)
[    0.139460] UDP hash table entries: 8192 (order: 6, 262144 bytes)
[    0.139488] UDP-Lite hash table entries: 8192 (order: 6, 262144 bytes)
[    0.139532] NET: Registered protocol family 1
[    0.139540] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
[    0.140096] PCI: CLS 0 bytes, default 64
[    0.140120] Trying to unpack rootfs image as initramfs...
[    0.283451] Freeing initrd memory: 13340K
[    0.283479] PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
[    0.283482] software IO TLB [mem 0x99f84000-0x9df84000] (64MB) mapped at [        (ptrval)-        (ptrval)]
[    0.283500] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2717868ea45, max_idle_ns: 440795316085 ns
[    0.283513] clocksource: Switched to clocksource tsc
[    0.283560] Scanning for low memory corruption every 60 seconds
[    0.283887] Initialise system trusted keyrings
[    0.283914] workingset: timestamp_bits=40 max_order=22 bucket_order=0
[    0.284693] zbud: loaded
[    0.285123] Key type asymmetric registered
[    0.285124] Asymmetric key parser 'x509' registered
[    0.285141] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 250)
[    0.285158] io scheduler noop registered
[    0.285159] io scheduler deadline registered
[    0.285180] io scheduler cfq registered (default)
[    0.285181] io scheduler mq-deadline registered
[    0.285182] io scheduler kyber registered
[    0.285687] intel_idle: MWAIT substates: 0x11142120
[    0.285687] intel_idle: v0.4.1 model 0x8E
[    0.285809] intel_idle: lapic_timer_reliable_states 0xffffffff
[    0.285977] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
[    0.287196] brd: module loaded
[    0.287200] intel_pstate: Intel P-state driver initializing
[    0.287304] intel_pstate: HWP enabled
[    0.287461] microcode: sig=0x806e9, pf=0x80, revision=0x5e
[    0.287484] microcode: Microcode Update Driver: v2.2.
[    0.287490] sched_clock: Marking stable (287481506, 0)->(283816095, 3665411)
[    0.287603] registered taskstats version 1
[    0.287603] Loading compiled-in X.509 certificates
[    0.287612] zswap: loaded using pool lzo/zbud
[    0.287665] AppArmor: AppArmor sha1 policy hashing enabled
[    0.549304] Freeing unused kernel memory: 1448K
[    0.557247] Write protecting the kernel read-only data: 12288k
[    0.558296] Freeing unused kernel memory: 2012K
[    0.558407] Freeing unused kernel memory: 84K
[    0.573773] stage-1-init: loading module spl...
[    0.577743] spl: loading out-of-tree module taints kernel.
[    0.579216] SPL: Loaded module v0.7.0-1
[    0.579870] stage-1-init: loading module zfs...
[    0.582233] znvpair: module license 'CDDL' taints kernel.
[    0.582233] Disabling lock debugging due to kernel taint
[    2.610797] ZFS: Loaded module v0.7.0-1, ZFS pool version 5000, ZFS filesystem version 5
[    2.611962] stage-1-init: loading module dm_mod...
[    2.619783] device-mapper: ioctl: 4.39.0-ioctl (2018-04-03) initialised: dm-devel@redhat.com
[    2.619951] stage-1-init: running udev...
[    2.623213] systemd-udevd[114]: starting version 238
[    2.646213] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
[    2.649697] rtc_cmos 00:02: RTC can wake from S4
[    2.650204] rtc_cmos 00:02: registered as rtc0
[    2.650221] rtc_cmos 00:02: alarms up to one month, y3k, 114 bytes nvram, hpet irqs
[    2.657132] serio: i8042 KBD port at 0x60,0x64 irq 1
[    2.657137] serio: i8042 AUX port at 0x60,0x64 irq 12
[    2.668822] SCSI subsystem initialized
[    2.675244] sdhci: Secure Digital Host Controller Interface driver
[    2.675245] sdhci: Copyright(c) Pierre Ossman
[    2.675247] ACPI: bus type USB registered
[    2.675268] usbcore: registered new interface driver usbfs
[    2.675276] usbcore: registered new interface driver hub
[    2.675295] usbcore: registered new device driver usb
[    2.678656] sdhci-pci 0000:02:00.0: SDHCI controller found [1217:8621] (rev 1)
[    2.678820] mmc0: Unknown controller version (3). You may experience problems.
[    2.679101] mmc0: SDHCI controller on PCI [0000:02:00.0] using ADMA
[    2.687048] libata version 3.00 loaded.
[    2.689475] xhci_hcd 0000:00:14.0: xHCI Host Controller
[    2.689480] xhci_hcd 0000:00:14.0: new USB bus registered, assigned bus number 1
[    2.690548] xhci_hcd 0000:00:14.0: hcc params 0x200077c1 hci version 0x100 quirks 0x00109810
[    2.690552] xhci_hcd 0000:00:14.0: cache line size of 64 is not supported
[    2.690670] usb usb1: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 4.17
[    2.690671] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    2.690672] usb usb1: Product: xHCI Host Controller
[    2.690673] usb usb1: Manufacturer: Linux 4.17.6 xhci-hcd
[    2.690674] usb usb1: SerialNumber: 0000:00:14.0
[    2.690748] hub 1-0:1.0: USB hub found
[    2.690762] hub 1-0:1.0: 12 ports detected
[    2.691379] xhci_hcd 0000:00:14.0: xHCI Host Controller
[    2.691381] xhci_hcd 0000:00:14.0: new USB bus registered, assigned bus number 2
[    2.691384] xhci_hcd 0000:00:14.0: Host supports USB 3.0  SuperSpeed
[    2.691408] usb usb2: New USB device found, idVendor=1d6b, idProduct=0003, bcdDevice= 4.17
[    2.691410] usb usb2: New USB device strings: Mfr=3, Product=2, SerialNumber=1
[    2.691410] usb usb2: Product: xHCI Host Controller
[    2.691411] usb usb2: Manufacturer: Linux 4.17.6 xhci-hcd
[    2.691412] usb usb2: SerialNumber: 0000:00:14.0
[    2.691471] hub 2-0:1.0: USB hub found
[    2.691481] hub 2-0:1.0: 6 ports detected
[    2.691568] usb: port power management may be unreliable
[    2.691894] ahci 0000:00:17.0: version 3.0
[    2.692077] ahci 0000:00:17.0: AHCI 0001.0301 32 slots 3 ports 6 Gbps 0x7 impl SATA mode
[    2.692079] ahci 0000:00:17.0: flags: 64bit ncq led clo only pio slum part deso sadm sds apst 
[    2.692423] scsi host0: ahci
[    2.692663] scsi host1: ahci
[    2.692722] scsi host2: ahci
[    2.692750] ata1: SATA max UDMA/133 abar m2048@0xe132c000 port 0xe132c100 irq 123
[    2.692752] ata2: SATA max UDMA/133 abar m2048@0xe132c000 port 0xe132c180 irq 123
[    2.692754] ata3: SATA max UDMA/133 abar m2048@0xe132c000 port 0xe132c200 irq 123
[    2.697663] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
[    2.997038] ata1: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[    2.997056] ata2: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
[    2.997072] ata3: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[    2.999351] ata3.00: ACPI cmd ef/02:00:00:00:00:a0 (SET FEATURES) succeeded
[    2.999353] ata3.00: ACPI cmd f5/00:00:00:00:00:a0 (SECURITY FREEZE LOCK) filtered out
[    2.999501] ata3.00: ACPI cmd ef/10:09:00:00:00:a0 (SET FEATURES) succeeded
[    3.000331] ata3.00: supports DRM functions and may not be fully accessible
[    3.000416] ata1.00: ACPI cmd ef/02:00:00:00:00:a0 (SET FEATURES) succeeded
[    3.000418] ata1.00: ACPI cmd f5/00:00:00:00:00:a0 (SECURITY FREEZE LOCK) filtered out
[    3.000501] ata1.00: ACPI cmd ef/10:09:00:00:00:a0 (SET FEATURES) succeeded
[    3.001207] ata1.00: supports DRM functions and may not be fully accessible
[    3.001258] ata2.00: ACPI cmd ef/02:00:00:00:00:a0 (SET FEATURES) rejected by device (Stat=0x51 Err=0x04)
[    3.001260] ata2.00: ACPI cmd f5/00:00:00:00:00:a0 (SECURITY FREEZE LOCK) filtered out
[    3.001262] ata2.00: ATAPI: HL-DT-ST DVDRAM GUE0N, LC20, max UDMA/133
[    3.001360] ata3.00: disabling queued TRIM support
[    3.001361] ata3.00: ATA-9: Samsung SSD 850 EVO M.2 1TB, EMT21B6Q, max UDMA/133
[    3.001362] ata3.00: 1953525168 sectors, multi 1: LBA48 NCQ (depth 31/32), AA
[    3.005502] ata3.00: ACPI cmd ef/02:00:00:00:00:a0 (SET FEATURES) succeeded
[    3.005504] ata3.00: ACPI cmd f5/00:00:00:00:00:a0 (SECURITY FREEZE LOCK) filtered out
[    3.005645] ata3.00: ACPI cmd ef/10:09:00:00:00:a0 (SET FEATURES) succeeded
[    3.006421] ata1.00: disabling queued TRIM support
[    3.006423] ata1.00: ATA-9: Samsung SSD 850 PRO 1TB, EXM04B6Q, max UDMA/133
[    3.006424] ata1.00: 2000409264 sectors, multi 1: LBA48 NCQ (depth 31/32), AA
[    3.006427] ata3.00: supports DRM functions and may not be fully accessible
[    3.007269] ata3.00: disabling queued TRIM support
[    3.007854] ata2.00: ACPI cmd ef/02:00:00:00:00:a0 (SET FEATURES) rejected by device (Stat=0x51 Err=0x04)
[    3.007856] ata2.00: ACPI cmd f5/00:00:00:00:00:a0 (SECURITY FREEZE LOCK) filtered out
[    3.007860] ata2.00: configured for UDMA/133
[    3.010075] ata3.00: configured for UDMA/133
[    3.010081] usb 1-6: new full-speed USB device number 2 using xhci_hcd
[    3.014401] ata1.00: ACPI cmd ef/02:00:00:00:00:a0 (SET FEATURES) succeeded
[    3.014403] ata1.00: ACPI cmd f5/00:00:00:00:00:a0 (SECURITY FREEZE LOCK) filtered out
[    3.014492] ata1.00: ACPI cmd ef/10:09:00:00:00:a0 (SET FEATURES) succeeded
[    3.015196] ata1.00: supports DRM functions and may not be fully accessible
[    3.020955] ata1.00: disabling queued TRIM support
[    3.026922] ata1.00: configured for UDMA/133
[    3.027122] scsi 0:0:0:0: Direct-Access     ATA      Samsung SSD 850  4B6Q PQ: 0 ANSI: 5
[    3.030806] scsi 1:0:0:0: CD-ROM            HL-DT-ST DVDRAM GUE0N     LC20 PQ: 0 ANSI: 5
[    3.051181] scsi 2:0:0:0: Direct-Access     ATA      Samsung SSD 850  1B6Q PQ: 0 ANSI: 5
[    3.055088] sd 0:0:0:0: [sda] 2000409264 512-byte logical blocks: (1.02 TB/954 GiB)
[    3.055098] sd 0:0:0:0: [sda] Write Protect is off
[    3.055100] sd 0:0:0:0: [sda] Mode Sense: 00 3a 00 00
[    3.055111] sd 0:0:0:0: [sda] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[    3.055228] sd 2:0:0:0: [sdb] 1953525168 512-byte logical blocks: (1.00 TB/932 GiB)
[    3.055235] sd 2:0:0:0: [sdb] Write Protect is off
[    3.055236] sd 2:0:0:0: [sdb] Mode Sense: 00 3a 00 00
[    3.055350] sd 2:0:0:0: [sdb] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[    3.055393]  sda: sda1 sda2
[    3.055592] sd 0:0:0:0: [sda] Attached SCSI disk
[    3.055820]  sdb: sdb1 sdb2
[    3.055994] sd 2:0:0:0: [sdb] Attached SCSI disk
[    3.078156] sr 1:0:0:0: [sr0] scsi3-mmc drive: 24x/24x writer dvd-ram cd/rw xa/form2 cdda tray
[    3.078158] cdrom: Uniform CD-ROM driver Revision: 3.20
[    3.078229] sr 1:0:0:0: Attached scsi CD-ROM sr0
[    3.080009] md/raid1:md127: active with 2 out of 2 mirrors
[    3.080023] md127: detected capacity change from 0 to 524222464
[    3.138416] usb 1-6: New USB device found, idVendor=8087, idProduct=0a2b, bcdDevice= 0.10
[    3.138418] usb 1-6: New USB device strings: Mfr=0, Product=0, SerialNumber=0
[    3.220236] random: fast init done
[    3.382028] stage-1-init: starting device mapper and LVM...
[    3.383341] random: lvm: uninitialized urandom read (4 bytes read)
[   92.268995] random: crng init done
[  146.299564] stage-1-init: importing root ZFS pool "tankSubi"...............................................................
[  160.134980] stage-1-init: Enter passphrase for 'tankSubi/encZFS':
[  160.135041] stage-1-init: 1 / 1 key(s) successfully loaded
[  160.141631] stage-1-init: mounting tankSubi/encZFS/Nixos on /...
[  160.143878]  zd0: p1 p2
[  160.544828] booting system configuration /nix/store/iw2jh6cpnqn56cjf0g3a76b3g1xksfjr-nixos-system-subi-18.09pre146020.e8ec91bb595
[  160.588339] stage-2-init: running activation script...
[  160.720890] stage-2-init: setting up /etc...
[  161.168790] NET: Registered protocol family 10
[  161.168982] Segment Routing with IPv6
[  161.179965] systemd[1]: systemd 238 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid)
[  161.192434] systemd[1]: Detected architecture x86-64.
[  161.195045] systemd[1]: Set hostname to <subi>.
[  161.206323] systemd-fstab-generator[7848]: Failed to generate unit name: Invalid argument
[  161.206568] systemd-fstab-generator[7848]: Failed to generate unit name: Invalid argument
[  161.206798] systemd-fstab-generator[7848]: Failed to generate unit name: Invalid argument
[  161.207036] systemd-fstab-generator[7848]: Failed to generate unit name: Invalid argument
[  161.207267] systemd-fstab-generator[7848]: Failed to generate unit name: Invalid argument
[  161.207495] systemd-fstab-generator[7848]: Failed to generate unit name: Invalid argument
[  161.207723] systemd-fstab-generator[7848]: Failed to generate unit name: Invalid argument
[  161.207953] systemd-fstab-generator[7848]: Failed to generate unit name: Invalid argument
[  161.208233] systemd-fstab-generator[7848]: Checking was requested for "//vpn-data.jus-law.ch/Advo", but it is not a device.
[  161.333194] systemd[1]: Created slice User and Session Slice.
[  161.333659] systemd[1]: Listening on udev Kernel Socket.
[  161.334025] systemd[1]: Reached target Libvirt guests shutdown.
[  161.334414] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
[  161.334824] systemd[1]: Listening on Journal Socket.
[  161.335755] systemd[1]: Mounting Huge Pages File System...
[  161.336584] systemd[1]: Starting Remount Root and Kernel File Systems...
[  161.361285] audit: type=1130 audit(1532024947.360:2): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=kmod-static-nodes comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.374126] audit: type=1130 audit(1532024947.372:3): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-tmpfiles-setup-dev comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.406397] audit: type=1130 audit(1532024947.405:4): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-udev-trigger comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.412920] audit: type=1130 audit(1532024947.411:5): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.426387] audit: type=1127 audit(1532024947.425:6): pid=8039 uid=0 auid=4294967295 ses=4294967295 msg=' comm="systemd-update-utmp" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd-update-utmp" hostname=? addr=? terminal=? res=success'
[  161.437650] audit: type=1130 audit(1532024947.436:7): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-udevd comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.438525] audit: type=1130 audit(1532024947.437:8): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-update-utmp comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.439348] audit: type=1130 audit(1532024947.438:9): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-random-seed comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.446332] audit: type=1130 audit(1532024947.445:10): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-journald comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.459348] vboxdrv: Found 4 processor cores
[  161.460393] systemd-journald[7975]: Received request to flush runtime journal from PID 1
[  161.475157] vboxdrv: TSC mode is Invariant, tentative frequency 2712000191 Hz
[  161.475158] vboxdrv: Successfully loaded version 5.2.12 (interface 0x00290001)
[  161.476361] VBoxNetAdp: Successfully started.
[  161.478914] VBoxNetFlt: Successfully started.
[  161.491133] tun: Universal TUN/TAP device driver, 1.6
[  161.503609] input: Lid Switch as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0D:00/input/input2
[  161.503623] ACPI: Lid Switch [LID]
[  161.503661] input: Sleep Button as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0C0E:00/input/input3
[  161.503667] ACPI: Sleep Button [SLPB]
[  161.503700] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input4
[  161.503705] ACPI: Power Button [PWRF]
[  161.543045] mei_me 0000:00:16.0: enabling device (0000 -> 0002)
[  161.548489] loop: module loaded
[  161.553113] acpi PNP0C14:01: duplicate WMI GUID 05901221-D566-11D1-B2F0-00A0C9062910 (first instance was on PNP0C14:00)
[  161.553880] acpi PNP0C14:02: duplicate WMI GUID 05901221-D566-11D1-B2F0-00A0C9062910 (first instance was on PNP0C14:00)
[  161.555301] audit: type=1130 audit(1532024947.554:11): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-modules-load comm="systemd" exe="/nix/store/mhjpsx24jwm660rkcf43yrm2kww8q8y9-systemd-238/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
[  161.573054] Linux agpgart interface v0.103
[  161.576656] thermal LNXTHERM:00: registered as thermal_zone1
[  161.576658] ACPI: Thermal Zone [THM0] (52 C)
[  161.585194] shpchp: Standard Hot Plug PCI Controller Driver version: 0.4
[  161.603791] Non-volatile memory driver v1.3
[  161.619847] ACPI: Battery Slot [BAT0] (battery present)
[  161.621963] ACPI: AC Adapter [AC] (on-line)
[  161.630848] thinkpad_acpi: ThinkPad ACPI Extras v0.26
[  161.630850] thinkpad_acpi: http://ibm-acpi.sf.net/
[  161.630851] thinkpad_acpi: ThinkPad BIOS R0DET85W (1.85 ), EC unknown
[  161.630851] thinkpad_acpi: Lenovo ThinkPad E570, model 20H5007RMZ
[  161.641935] thinkpad_acpi: radio switch found; radios are enabled
[  161.642058] thinkpad_acpi: This ThinkPad has standard ACPI backlight brightness control, supported by the ACPI video driver
[  161.642058] thinkpad_acpi: Disabling thinkpad-acpi brightness events by default...
[  161.666079] r8169 Gigabit Ethernet driver 2.3LK-NAPI loaded
[  161.666086] r8169 0000:04:00.0: can't disable ASPM; OS doesn't have ASPM control
[  161.670196] thinkpad_acpi: rfkill switch tpacpi_bluetooth_sw: radio is unblocked
[  161.670497] r8169 0000:04:00.0 eth0: RTL8168g/8111g at 0x0000000009d3c08d, 54:e1:ad:34:d4:77, XID 10900800 IRQ 125
[  161.670499] r8169 0000:04:00.0 eth0: jumbo features [frames: 9200 bytes, tx checksumming: ko]
[  161.700722] thinkpad_acpi: Standard ACPI backlight interface available, not loading native one
[  161.709083] cfg80211: Loading compiled-in X.509 certificates for regulatory database
[  161.719524] RAPL PMU: API unit is 2^-32 Joules, 5 fixed counters, 655360 ms ovfl timer
[  161.719525] RAPL PMU: hw unit of domain pp0-core 2^-14 Joules
[  161.719526] RAPL PMU: hw unit of domain package 2^-14 Joules
[  161.719527] RAPL PMU: hw unit of domain dram 2^-14 Joules
[  161.719527] RAPL PMU: hw unit of domain pp1-gpu 2^-14 Joules
[  161.719528] RAPL PMU: hw unit of domain psys 2^-14 Joules
[  161.728908] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
[  161.730967] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
[  161.730969] cfg80211: failed to load regulatory.db
[  161.743133] cryptd: max_cpu_qlen set to 1000
[  161.756790] AVX2 version of gcm_enc/dec engaged.
[  161.756791] AES CTR mode by8 optimization enabled
[  161.795596] Intel(R) Wireless WiFi driver for Linux
[  161.795597] Copyright(c) 2003- 2015 Intel Corporation
[  161.813866] iwlwifi 0000:05:00.0: Direct firmware load for iwlwifi-8265-36.ucode failed with error -2
[  161.813881] iwlwifi 0000:05:00.0: Direct firmware load for iwlwifi-8265-35.ucode failed with error -2
[  161.823116] thinkpad_acpi: battery 1 registered (start 95, stop 100)
[  161.823125] battery: new extension: ThinkPad Battery Extension
[  161.823179] input: ThinkPad Extra Buttons as /devices/platform/thinkpad_acpi/input/input5
[  161.828904] iwlwifi 0000:05:00.0: loaded firmware version 34.0.1 op_mode iwlmvm
[  161.978353] [drm] Replacing VGA console driver
[  161.979436] iwlwifi 0000:05:00.0: Detected Intel(R) Dual Band Wireless AC 8265, REV=0x230
[  161.980053] Console: switching to colour dummy device 80x25
[  161.983056] [drm] Supports vblank timestamp caching Rev 2 (21.10.2013).
[  161.983057] [drm] Driver supports precise vblank timestamp query.
[  161.983619] i915 0000:00:02.0: vgaarb: changed VGA decodes: olddecodes=io+mem,decodes=io+mem:owns=io+mem
[  161.986502] [drm] Finished loading DMC firmware i915/kbl_dmc_ver1_04.bin (v1.4)
[  161.992450] Bluetooth: Core ver 2.22
[  161.992461] NET: Registered protocol family 31
[  161.992461] Bluetooth: HCI device and connection manager initialized
[  161.992464] Bluetooth: HCI socket layer initialized
[  161.992466] Bluetooth: L2CAP socket layer initialized
[  161.992471] Bluetooth: SCO socket layer initialized
[  162.005429] usbcore: registered new interface driver btusb
[  162.007951] [drm] Initialized i915 1.6.0 20180308 for 0000:00:02.0 on minor 0
[  162.008539] intel_pmc_core:  initialized
[  162.010087] ACPI: Video Device [GFX0] (multi-head: yes  rom: no  post: no)
[  162.010259] input: Video Bus as /devices/LNXSYSTM:00/LNXSYBUS:00/PNP0A08:00/LNXVIDEO:00/input/input7
[  162.011462] Bluetooth: hci0: Firmware revision 0.1 build 173 week 45 2017
[  162.012132] snd_hda_intel 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])
[  162.039457] iwlwifi 0000:05:00.0: base HW address: 44:03:2c:e9:3d:38
[  162.056033] r8169 0000:04:00.0 enp4s0: renamed from eth0
[  162.117841] ieee80211 phy0: Selected rate control algorithm 'iwl-mvm-rs'
[  162.118091] thermal thermal_zone3: failed to read out thermal zone (-61)
[  162.121400] iwlwifi 0000:05:00.0 wlp5s0: renamed from wlan0
[  162.155237] EXT4-fs (md127): mounted filesystem with ordered data mode. Opts: (null)
[  162.538620] fbcon: inteldrmfb (fb0) is primary device
[  162.616360] psmouse serio1: synaptics: queried max coordinates: x [..5676], y [..4758]
[  162.660222] psmouse serio1: synaptics: queried min coordinates: x [1266..], y [1096..]
[  162.660227] psmouse serio1: synaptics: Your touchpad (PNP: LEN2043 PNP0f13) says it can support a different bus. If i2c-hid and hid-rmi are not used, you might want to try setting psmouse.synaptics_intertouch to 1 and report this to linux-input@vger.kernel.org.
[  162.748459] psmouse serio1: synaptics: Touchpad model: 1, fw: 8.2, id: 0x1e2b1, caps: 0xf007a3/0x943300/0x12e800/0x410000, board id: 3157, fw id: 2405942
[  162.748465] psmouse serio1: synaptics: serio: Synaptics pass-through port at isa0060/serio1/input0
[  162.802853] input: SynPS/2 Synaptics TouchPad as /devices/platform/i8042/serio1/input/input6
[  163.037354] mousedev: PS/2 mouse device common for all mice
[  163.245903] psmouse serio2: trackpoint: failed to get extended button data, assuming 3 buttons
[  163.261013] usb 1-2: new high-speed USB device number 3 using xhci_hcd
[  163.388591] usb 1-2: New USB device found, idVendor=2109, idProduct=2813, bcdDevice=90.11
[  163.388593] usb 1-2: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  163.388594] usb 1-2: Product: USB2.0 Hub
[  163.388595] usb 1-2: Manufacturer: VIA Labs, Inc.
[  163.389767] hub 1-2:1.0: USB hub found
[  163.390653] hub 1-2:1.0: 4 ports detected
[  163.417398] psmouse serio2: trackpoint: IBM TrackPoint firmware: 0x0e, buttons: 3/3
[  163.542818] usb 2-2: new SuperSpeed USB device number 2 using xhci_hcd
[  163.639970] usb 2-2: New USB device found, idVendor=2109, idProduct=0813, bcdDevice=90.11
[  163.639972] usb 2-2: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  163.639973] usb 2-2: Product: USB3.0 Hub
[  163.639974] usb 2-2: Manufacturer: VIA Labs, Inc.
[  163.642178] hub 2-2:1.0: USB hub found
[  163.642409] hub 2-2:1.0: 4 ports detected
[  163.669930] Console: switching to colour frame buffer device 240x67
[  163.683047] input: TPPS/2 IBM TrackPoint as /devices/platform/i8042/serio1/serio2/input/input8
[  163.689173] i915 0000:00:02.0: fb0: inteldrmfb frame buffer device
[  163.718012] usb 1-2.4: new high-speed USB device number 4 using xhci_hcd
[  163.809602] usb 1-2.4: New USB device found, idVendor=2109, idProduct=2813, bcdDevice=90.11
[  163.809604] usb 1-2.4: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  163.809605] usb 1-2.4: Product: USB2.0 Hub
[  163.809606] usb 1-2.4: Manufacturer: VIA Labs, Inc.
[  163.810516] hub 1-2.4:1.0: USB hub found
[  163.810694] hub 1-2.4:1.0: 4 ports detected
[  164.017062] usb 2-2.2: new SuperSpeed USB device number 3 using xhci_hcd
[  164.019545] snd_hda_codec_conexant hdaudioC0D0: CX20753/4: BIOS auto-probing.
[  164.019806] snd_hda_codec_conexant hdaudioC0D0: autoconfig for CX20753/4: line_outs=1 (0x17/0x0/0x0/0x0/0x0) type:speaker
[  164.019807] snd_hda_codec_conexant hdaudioC0D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
[  164.019809] snd_hda_codec_conexant hdaudioC0D0:    hp_outs=1 (0x16/0x0/0x0/0x0/0x0)
[  164.019810] snd_hda_codec_conexant hdaudioC0D0:    mono: mono_out=0x0
[  164.019810] snd_hda_codec_conexant hdaudioC0D0:    inputs:
[  164.019812] snd_hda_codec_conexant hdaudioC0D0:      Mic=0x19
[  164.020630] snd_hda_codec_conexant hdaudioC0D0: Enable sync_write for stable communication
[  164.029805] usb 2-2.2: New USB device found, idVendor=1058, idProduct=10b8, bcdDevice=10.12
[  164.029807] usb 2-2.2: New USB device strings: Mfr=1, Product=2, SerialNumber=5
[  164.029809] usb 2-2.2: Product: Elements 10B8
[  164.029810] usb 2-2.2: Manufacturer: Western Digital
[  164.029811] usb 2-2.2: SerialNumber: 575848314536353048554353
[  164.038096] input: HDA Digital PCBeep as /devices/pci0000:00/0000:00:1f.3/sound/card0/input9
[  164.038692] input: HDA Intel PCH Mic as /devices/pci0000:00/0000:00:1f.3/sound/card0/input10
[  164.040114] input: HDA Intel PCH Headphone as /devices/pci0000:00/0000:00:1f.3/sound/card0/input11
[  164.040982] input: HDA Intel PCH HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input12
[  164.041050] input: HDA Intel PCH HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input13
[  164.041094] input: HDA Intel PCH HDMI/DP,pcm=8 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input14
[  164.041134] input: HDA Intel PCH HDMI/DP,pcm=9 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input15
[  164.041176] input: HDA Intel PCH HDMI/DP,pcm=10 as /devices/pci0000:00/0000:00:1f.3/sound/card0/input16
[  164.105019] usb 1-2.4.1: new full-speed USB device number 5 using xhci_hcd
[  164.194609] usb 1-2.4.1: New USB device found, idVendor=0557, idProduct=8021, bcdDevice= 1.00
[  164.194610] usb 1-2.4.1: New USB device strings: Mfr=0, Product=0, SerialNumber=0
[  164.197608] hub 1-2.4.1:1.0: USB hub found
[  164.197733] hub 1-2.4.1:1.0: 4 ports detected
[  164.303246] usb 2-2.4: new SuperSpeed USB device number 4 using xhci_hcd
[  164.400898] usb 2-2.4: New USB device found, idVendor=2109, idProduct=0813, bcdDevice=90.11
[  164.400900] usb 2-2.4: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  164.400901] usb 2-2.4: Product: USB3.0 Hub
[  164.400902] usb 2-2.4: Manufacturer: VIA Labs, Inc.
[  164.403418] hub 2-2.4:1.0: USB hub found
[  164.403654] hub 2-2.4:1.0: 4 ports detected
[  164.476010] usb 1-2.4.3: new high-speed USB device number 6 using xhci_hcd
[  164.566226] usb 1-2.4.3: New USB device found, idVendor=1a40, idProduct=0101, bcdDevice= 1.11
[  164.566228] usb 1-2.4.3: New USB device strings: Mfr=0, Product=1, SerialNumber=0
[  164.566229] usb 1-2.4.3: Product: USB 2.0 Hub
[  164.567098] hub 1-2.4.3:1.0: USB hub found
[  164.567116] hub 1-2.4.3:1.0: 4 ports detected
[  164.630022] usb 1-2.4.1.1: new full-speed USB device number 7 using xhci_hcd
[  164.732805] usb 1-2.4.1.1: New USB device found, idVendor=046d, idProduct=c534, bcdDevice=29.00
[  164.732807] usb 1-2.4.1.1: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  164.732808] usb 1-2.4.1.1: Product: USB Receiver
[  164.732809] usb 1-2.4.1.1: Manufacturer: Logitech
[  164.793276] usb 1-2.4.4: new high-speed USB device number 8 using xhci_hcd
[  164.883848] usb 1-2.4.4: New USB device found, idVendor=2109, idProduct=2813, bcdDevice=90.14
[  164.883851] usb 1-2.4.4: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  164.883852] usb 1-2.4.4: Product: USB2.0 Hub
[  164.883854] usb 1-2.4.4: Manufacturer: VIA Labs, Inc.
[  164.886350] hub 1-2.4.4:1.0: USB hub found
[  164.887117] hub 1-2.4.4:1.0: 4 ports detected
[  164.887847] usb-storage 2-2.2:1.0: USB Mass Storage device detected
[  164.887899] scsi host3: usb-storage 2-2.2:1.0
[  164.887983] usbcore: registered new interface driver usb-storage
[  164.891400] usbcore: registered new interface driver uas
[  164.942498] hidraw: raw HID events driver (C) Jiri Kosina
[  164.991837] usb 2-2.4.4: new SuperSpeed USB device number 5 using xhci_hcd
[  165.106693] usb 2-2.4.4: New USB device found, idVendor=2109, idProduct=0813, bcdDevice=90.15
[  165.106694] usb 2-2.4.4: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  165.106695] usb 2-2.4.4: Product: USB3.0 Hub
[  165.106696] usb 2-2.4.4: Manufacturer: VIA Labs, Inc.
[  165.120360] hub 2-2.4.4:1.0: USB hub found
[  165.122858] hub 2-2.4.4:1.0: 4 ports detected
[  165.547467] usb 2-2.4.4.1: new SuperSpeed USB device number 6 using xhci_hcd
[  165.559202] usb 2-2.4.4.1: LPM exit latency is zeroed, disabling LPM.
[  165.564645] usb 2-2.4.4.1: New USB device found, idVendor=0480, idProduct=a006, bcdDevice= 0.01
[  165.564647] usb 2-2.4.4.1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[  165.564648] usb 2-2.4.4.1: Product: External USB 3.0
[  165.564650] usb 2-2.4.4.1: Manufacturer: Toshiba
[  165.564651] usb 2-2.4.4.1: SerialNumber: 2012110725463
[  165.568502] usb-storage 2-2.4.4.1:1.0: USB Mass Storage device detected
[  165.571065] scsi host4: usb-storage 2-2.4.4.1:1.0
[  165.611363] usbcore: registered new interface driver usbhid
[  165.611364] usbhid: USB HID core driver
[  165.619116] input: Logitech USB Receiver as /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.4/1-2.4.1/1-2.4.1.1/1-2.4.1.1:1.0/0003:046D:C534.0001/input/input17
[  165.655050] usb 2-2.4.4.3: new SuperSpeed USB device number 7 using xhci_hcd
[  165.668318] usb 2-2.4.4.3: New USB device found, idVendor=1058, idProduct=259d, bcdDevice=10.12
[  165.668319] usb 2-2.4.4.3: New USB device strings: Mfr=2, Product=3, SerialNumber=1
[  165.668320] usb 2-2.4.4.3: Product: My Passport 259D
[  165.668321] usb 2-2.4.4.3: Manufacturer: Western Digital
[  165.668322] usb 2-2.4.4.3: SerialNumber: 575831314439353045345950
[  165.670828] usb-storage 2-2.4.4.3:1.0: USB Mass Storage device detected
[  165.670894] scsi host5: usb-storage 2-2.4.4.3:1.0
[  165.672397] hid-generic 0003:046D:C534.0001: input,hidraw0: USB HID v1.11 Keyboard [Logitech USB Receiver] on usb-0000:00:14.0-2.4.1.1/input0
[  165.672654] input: Logitech USB Receiver as /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.4/1-2.4.1/1-2.4.1.1/1-2.4.1.1:1.1/0003:046D:C534.0002/input/input18
[  165.724868] hid-generic 0003:046D:C534.0002: input,hiddev96,hidraw1: USB HID v1.11 Mouse [Logitech USB Receiver] on usb-0000:00:14.0-2.4.1.1/input1
[  165.725128] input: Logitech USB Receiver as /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.4/1-2.4.1/1-2.4.1.1/1-2.4.1.1:1.2/0003:046D:C534.0003/input/input19
[  165.777738] hid-generic 0003:046D:C534.0003: input,hidraw2: USB HID v1.11 Mouse [Logitech USB Receiver] on usb-0000:00:14.0-2.4.1.1/input2
[  165.921149] scsi 3:0:0:0: Direct-Access     WD       Elements 10B8    1012 PQ: 0 ANSI: 6
[  165.921445] sd 3:0:0:0: [sdc] 732558336 4096-byte logical blocks: (3.00 TB/2.73 TiB)
[  165.921662] sd 3:0:0:0: [sdc] Write Protect is off
[  165.921665] sd 3:0:0:0: [sdc] Mode Sense: 47 00 10 08
[  165.921881] sd 3:0:0:0: [sdc] No Caching mode page found
[  165.921910] sd 3:0:0:0: [sdc] Assuming drive cache: write through
[  166.624984] scsi 4:0:0:0: Direct-Access     TOSHIBA  External USB 3.0 0001 PQ: 0 ANSI: 6
[  166.625290] sd 4:0:0:0: [sdd] 2930277168 512-byte logical blocks: (1.50 TB/1.36 TiB)
[  166.625485] sd 4:0:0:0: [sdd] Write Protect is off
[  166.625487] sd 4:0:0:0: [sdd] Mode Sense: 33 00 00 08
[  166.625680] sd 4:0:0:0: [sdd] Write cache: disabled, read cache: enabled, doesn't support DPO or FUA
[  166.689267] scsi 5:0:0:0: Direct-Access     WD       My Passport 259D 1012 PQ: 0 ANSI: 6
[  166.689757] scsi 5:0:0:1: Enclosure         WD       SES Device       1012 PQ: 0 ANSI: 6
[  166.689861] sd 5:0:0:0: [sde] Very big device. Trying to use READ CAPACITY(16).
[  166.690188] sd 5:0:0:0: [sde] 7813969920 512-byte logical blocks: (4.00 TB/3.64 TiB)
[  166.690190] sd 5:0:0:0: [sde] 4096-byte physical blocks
[  166.690580] sd 5:0:0:0: [sde] Write Protect is off
[  166.690582] sd 5:0:0:0: [sde] Mode Sense: 53 00 10 08
[  166.691029] sd 5:0:0:0: [sde] No Caching mode page found
[  166.691061] sd 5:0:0:0: [sde] Assuming drive cache: write through
[  169.237093] usb 1-2.4.4.4: new full-speed USB device number 9 using xhci_hcd
[  169.330155] usb 1-2.4.4.4: New USB device found, idVendor=072f, idProduct=90cc, bcdDevice= 1.00
[  169.330157] usb 1-2.4.4.4: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  169.330158] usb 1-2.4.4.4: Product: CCID USB Reader
[  169.330159] usb 1-2.4.4.4: Manufacturer: ACS
[  170.697647]  sdd: sdd1 sdd9
[  170.698506] sd 4:0:0:0: [sdd] Attached SCSI disk
[  171.925102]  sdc: sdc1
[  171.929780] sd 3:0:0:0: [sdc] Attached SCSI disk
[  172.294274] scsi 5:0:0:1: Wrong diagnostic page; asked for 1 got 8
[  172.294299] scsi 5:0:0:1: Failed to get diagnostic page 0x1
[  172.294316] scsi 5:0:0:1: Failed to bind enclosure -19
[  172.294346] ses 5:0:0:1: Attached Enclosure device
[  172.297891]  sde: sde1 sde9
[  172.298712] sd 5:0:0:0: [sde] Attached SCSI disk
[  173.247761] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[  173.247765] Bluetooth: BNEP socket layer initialized
[  173.407194] wireguard: WireGuard 0.0.20180708 loaded. See www.wireguard.com for information.
[  173.407195] wireguard: Copyright (C) 2015-2018 Jason A. Donenfeld <Jason@zx2c4.com>. All Rights Reserved.
[  173.559953] IPv6: ADDRCONF(NETDEV_UP): enp4s0: link is not ready
[  173.633942] r8169 0000:04:00.0 enp4s0: link down
[  173.634010] IPv6: ADDRCONF(NETDEV_UP): enp4s0: link is not ready
[  173.640980] IPv6: ADDRCONF(NETDEV_UP): wlp5s0: link is not ready
[  173.743649] systemd-journald[7975]: Failed to set ACL on /var/log/journal/b09461d716894dacb62c58b9d44ba8b2/user-1000.journal, ignoring: Operation not supported
[  173.872356] IPv6: ADDRCONF(NETDEV_UP): wlp5s0: link is not ready
[  174.119381] IPv6: ADDRCONF(NETDEV_UP): wlp5s0: link is not ready
[  174.204338] NET: Registered protocol family 17
[  174.247813] IPv6: ADDRCONF(NETDEV_UP): wlp5s0: link is not ready
[  174.493642] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
[  174.494269] virbr0: port 1(virbr0-nic) entered blocking state
[  174.494271] virbr0: port 1(virbr0-nic) entered disabled state
[  174.494305] device virbr0-nic entered promiscuous mode
[  174.615062] virbr0: port 1(virbr0-nic) entered blocking state
[  174.615064] virbr0: port 1(virbr0-nic) entered listening state
[  174.680161] virbr0: port 1(virbr0-nic) entered disabled state
[  176.555690] r8169 0000:04:00.0 enp4s0: link up
[  176.555710] IPv6: ADDRCONF(NETDEV_CHANGE): enp4s0: link becomes ready
[  180.295380] Bluetooth: RFCOMM TTY layer initialized
[  180.295386] Bluetooth: RFCOMM socket layer initialized
[  180.295390] Bluetooth: RFCOMM ver 1.11
[  187.795476] usb 1-4: new full-speed USB device number 10 using xhci_hcd
[  187.923083] usb 1-4: New USB device found, idVendor=04b4, idProduct=0004, bcdDevice= 0.00
[  187.923086] usb 1-4: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  187.923088] usb 1-4: Product: USB-Serial (Single Channel)
[  187.923090] usb 1-4: Manufacturer: Cypress Semiconductor
[  214.043934] FS-Cache: Loaded
[  214.045124] Key type dns_resolver registered
[  214.085347] FS-Cache: Netfs 'cifs' registered for caching
[  214.085437] Key type cifs.spnego registered
[  214.085440] Key type cifs.idmap registered
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.6, NixOS, 18.09pre146020.e8ec91bb595 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(hyper): `"nixos-18.03pre123638.1258d9a4914"`
 - channels(root): `"nixos-18.09pre146020.e8ec91bb595"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43797
