From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMDGPU driver doesn't work on Pitcairn GPU. [6.topic: nixos]
Date: Sun, 03 Dec 2017 18:28:18 +0000
Message-ID: <31301.c348803436@nixpkgs.nixlore.dev>
In-Reply-To: <31301@nixpkgs.nixlore.dev>
References: <31301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31301#issuecomment-348803436
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here with an RX 550 that worked fine on Arch a couple months ago:

    # lspci -v -nn -s 01:00.0
    01:00.0 VGA compatible controller [0300]: Advanced Micro Devices, Inc. [AMD/ATI] Lexa PRO [Radeon RX 550] [1002:699f] (rev c7) (prog-if 00 [VGA controller])
    	Subsystem: Sapphire Technology Limited Device [1da2:e367]
    	Flags: bus master, fast devsel, latency 0, IRQ 27, NUMA node 0
    	Memory at c0000000 (64-bit, prefetchable) [size=256M]
    	Memory at dfe00000 (64-bit, prefetchable) [size=2M]
    	I/O ports at ee00 [size=256]
    	Memory at fde80000 (32-bit, non-prefetchable) [size=256K]
    	[virtual] Expansion ROM at 000c0000 [disabled] [size=128K]
    	Capabilities: [48] Vendor Specific Information: Len=08 <?>
    	Capabilities: [50] Power Management version 3
    	Capabilities: [58] Express Legacy Endpoint, MSI 00
    	Capabilities: [a0] MSI: Enable+ Count=1/1 Maskable- 64bit+
    	Capabilities: [100] Vendor Specific Information: ID=0001 Rev=1 Len=010 <?>
    	Capabilities: [150] Advanced Error Reporting
    	Capabilities: [200] #15
    	Capabilities: [270] #19
    	Capabilities: [2b0] Address Translation Service (ATS)
    	Capabilities: [2c0] Page Request Interface (PRI)
    	Capabilities: [2d0] Process Address Space ID (PASID)
    	Capabilities: [320] Latency Tolerance Reporting
    	Capabilities: [328] Alternative Routing-ID Interpretation (ARI)
    	Capabilities: [370] L1 PM Substates
    	Kernel driver in use: amdgpu
    	Kernel modules: amdgpu

This is NixOS 17.09 with the 4.13 series kernel. Both *amdgpu* and *radeon* are
blacklisted in the initrd.

When doing a manual ``modprobe amdgpu``, the screen (both of them, actually)
goes black. Kernel messages:

    Dec 03 19:19:33 phlegethon systemd-udevd[817]: Specified group 'kvm' unknown
    Dec 03 19:19:33 phlegethon kernel: Linux agpgart interface v0.103
    Dec 03 19:19:33 phlegethon kernel: [drm] amdgpu kernel modesetting enabled.
    Dec 03 19:19:33 phlegethon kernel: AMD IOMMUv2 driver by Joerg Roedel <jroedel@suse.de>
    Dec 03 19:19:33 phlegethon kernel: AMD IOMMUv2 functionality not available on this system
    Dec 03 19:19:33 phlegethon kernel: CRAT table not found
    Dec 03 19:19:33 phlegethon kernel: Finished initializing topology ret=0
    Dec 03 19:19:33 phlegethon kernel: kfd kfd: Initialized module
    Dec 03 19:19:33 phlegethon kernel: [drm] initializing kernel modesetting (POLARIS12 0x1002:0x699F 0x1DA2:0xE367 0xC7).
    Dec 03 19:19:33 phlegethon kernel: [drm] register mmio base: 0xFDE80000
    Dec 03 19:19:33 phlegethon kernel: [drm] register mmio size: 262144
    Dec 03 19:19:33 phlegethon kernel: [drm] probing gen 2 caps for device 1022:9603 = 300d02/0
    Dec 03 19:19:33 phlegethon kernel: [drm] probing mlw for device 1022:9603 = 300d02
    Dec 03 19:19:33 phlegethon kernel: [drm] UVD is enabled in VM mode
    Dec 03 19:19:33 phlegethon kernel: [drm] VCE enabled in VM mode
    Dec 03 19:19:33 phlegethon kernel: [drm] BIOS signature incorrect 20 7
    Dec 03 19:19:33 phlegethon kernel: amdgpu 0000:01:00.0: Invalid PCI ROM header signature: expecting 0xaa55, got 0xffff
    Dec 03 19:19:33 phlegethon kernel: ATOM BIOS: 113-3676M-UO1
    Dec 03 19:19:33 phlegethon kernel: [drm] GPU post is not needed
    Dec 03 19:19:33 phlegethon kernel: [drm] vm size is 64 GB, block size is 13-bit
    Dec 03 19:19:33 phlegethon kernel: amdgpu 0000:01:00.0: VRAM: 4096M 0x0000000000000000 - 0x00000000FFFFFFFF (4096M used)
    Dec 03 19:19:33 phlegethon kernel: amdgpu 0000:01:00.0: GTT: 4096M 0x0000000100000000 - 0x00000001FFFFFFFF
    Dec 03 19:19:33 phlegethon kernel: [drm] Detected VRAM RAM=4096M, BAR=256M
    Dec 03 19:19:33 phlegethon kernel: [drm] RAM width 128bits GDDR5
    Dec 03 19:19:33 phlegethon kernel: [TTM] Zone  kernel: Available graphics memory: 12346612 kiB
    Dec 03 19:19:33 phlegethon kernel: [TTM] Zone   dma32: Available graphics memory: 2097152 kiB
    Dec 03 19:19:33 phlegethon kernel: [TTM] Initializing pool allocator
    Dec 03 19:19:33 phlegethon kernel: [TTM] Initializing DMA pool allocator
    Dec 03 19:19:33 phlegethon kernel: [drm] amdgpu: 4096M of VRAM memory ready
    Dec 03 19:19:33 phlegethon kernel: [drm] amdgpu: 4096M of GTT memory ready.
    Dec 03 19:19:33 phlegethon kernel: [drm] GART: num cpu pages 1048576, num gpu pages 1048576
    Dec 03 19:19:33 phlegethon kernel: [drm] PCIE GART of 4096M enabled (table at 0x0000000000040000).
    Dec 03 19:19:33 phlegethon kernel: [drm] Supports vblank timestamp caching Rev 2 (21.10.2013).
    Dec 03 19:19:33 phlegethon kernel: [drm] Driver supports precise vblank timestamp query.
    Dec 03 19:19:33 phlegethon kernel: amdgpu 0000:01:00.0: amdgpu: using MSI.
    Dec 03 19:19:33 phlegethon kernel: [drm] amdgpu: irq initialized.
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] amdgpu: powerplay sw initialized
    Dec 03 19:19:34 phlegethon kernel: [drm] AMDGPU Display Connectors
    Dec 03 19:19:34 phlegethon kernel: [drm] Connector 0:
    Dec 03 19:19:34 phlegethon kernel: [drm]   DP-1
    Dec 03 19:19:34 phlegethon kernel: [drm]   HPD5
    Dec 03 19:19:34 phlegethon kernel: [drm]   DDC: 0x4868 0x4868 0x4869 0x4869 0x486a 0x486a 0x486b 0x486b
    Dec 03 19:19:34 phlegethon kernel: [drm]   Encoders:
    Dec 03 19:19:34 phlegethon kernel: [drm]     DFP1: INTERNAL_UNIPHY1
    Dec 03 19:19:34 phlegethon kernel: [drm] Connector 1:
    Dec 03 19:19:34 phlegethon kernel: [drm]   HDMI-A-1
    Dec 03 19:19:34 phlegethon kernel: [drm]   HPD3
    Dec 03 19:19:34 phlegethon kernel: [drm]   DDC: 0x4874 0x4874 0x4875 0x4875 0x4876 0x4876 0x4877 0x4877
    Dec 03 19:19:34 phlegethon kernel: [drm]   Encoders:
    Dec 03 19:19:34 phlegethon kernel: [drm]     DFP2: INTERNAL_UNIPHY1
    Dec 03 19:19:34 phlegethon kernel: [drm] Connector 2:
    Dec 03 19:19:34 phlegethon kernel: [drm]   DVI-D-1
    Dec 03 19:19:34 phlegethon kernel: [drm]   HPD4
    Dec 03 19:19:34 phlegethon kernel: [drm]   DDC: 0x4878 0x4878 0x4879 0x4879 0x487a 0x487a 0x487b 0x487b
    Dec 03 19:19:34 phlegethon kernel: [drm]   Encoders:
    Dec 03 19:19:34 phlegethon kernel: [drm]     DFP3: INTERNAL_UNIPHY
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 0 use gpu addr 0x0000000100000008, cpu addr 0xffff8a48ccef3008
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 1 use gpu addr 0x0000000100000018, cpu addr 0xffff8a48ccef3018
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 2 use gpu addr 0x0000000100000028, cpu addr 0xffff8a48ccef3028
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 3 use gpu addr 0x0000000100000038, cpu addr 0xffff8a48ccef3038
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 4 use gpu addr 0x0000000100000048, cpu addr 0xffff8a48ccef3048
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 5 use gpu addr 0x0000000100000058, cpu addr 0xffff8a48ccef3058
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 6 use gpu addr 0x0000000100000068, cpu addr 0xffff8a48ccef3068
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 7 use gpu addr 0x0000000100000078, cpu addr 0xffff8a48ccef3078
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 8 use gpu addr 0x0000000100000088, cpu addr 0xffff8a48ccef3088
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 9 use gpu addr 0x000000010000009c, cpu addr 0xffff8a48ccef309c
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 10 use gpu addr 0x00000001000000ac, cpu addr 0xffff8a48ccef30ac
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 11 use gpu addr 0x00000001000000bc, cpu addr 0xffff8a48ccef30bc
    Dec 03 19:19:34 phlegethon kernel: [drm] Found UVD firmware Version: 1.79 Family ID: 16
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 12 use gpu addr 0x0000000000a2d420, cpu addr 0xffffad9605a5a420
    Dec 03 19:19:34 phlegethon kernel: [drm] Found VCE firmware Version: 52.4 Binary ID: 3
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 13 use gpu addr 0x00000001000000dc, cpu addr 0xffff8a48ccef30dc
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fence driver on ring 14 use gpu addr 0x00000001000000ec, cpu addr 0xffff8a48ccef30ec
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] [AVFS] Something is broken. See log!
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] Can't find requested voltage id in vdd_dep_on_sclk table!
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] Can't find requested voltage id in vdd_dep_on_sclk table!
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] Can't find requested voltage id in vdd_dep_on_sclk table!
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] Can't find requested voltage id in vdd_dep_on_sclk table!
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] Can't find requested voltage id in vdd_dep_on_sclk table!
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] Can't find requested voltage id in vdd_dep_on_sclk table!
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] Can't find requested voltage id in vdd_dep_on_sclk table!
    Dec 03 19:19:34 phlegethon kernel: amdgpu: [powerplay] Can't find requested voltage id in vdd_dep_on_sclk table!
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 0 succeeded in 16 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 9 succeeded in 10 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 1 succeeded in 9 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 2 succeeded in 3 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 3 succeeded in 3 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 4 succeeded in 3 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 5 succeeded in 7 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 6 succeeded in 3 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 7 succeeded in 3 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 8 succeeded in 4 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 10 succeeded in 7 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 11 succeeded in 7 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 12 succeeded in 1 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] UVD initialized successfully.
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 13 succeeded in 6 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] ring test on 14 succeeded in 3 usecs
    Dec 03 19:19:34 phlegethon kernel: [drm] VCE initialized successfully.
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 0 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 1 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 2 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 3 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 4 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 5 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 6 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 7 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 8 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 9 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 10 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 11 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 12 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] ib test on ring 13 succeeded
    Dec 03 19:19:34 phlegethon kernel: [drm] fb mappable at 0xC0C37000
    Dec 03 19:19:34 phlegethon kernel: [drm] vram apper at 0xC0000000
    Dec 03 19:19:34 phlegethon kernel: [drm] size 8294400
    Dec 03 19:19:34 phlegethon kernel: [drm] fb depth is 24
    Dec 03 19:19:34 phlegethon kernel: [drm]    pitch is 7680
    Dec 03 19:19:34 phlegethon kernel: fbcon: amdgpudrmfb (fb0) is primary device
    Dec 03 19:19:34 phlegethon kernel: Console: switching to colour frame buffer device 240x67
    Dec 03 19:19:34 phlegethon kernel: amdgpu 0000:01:00.0: fb0: amdgpudrmfb frame buffer device
    Dec 03 19:19:34 phlegethon kernel: [drm] Initialized amdgpu 3.18.0 20150101 for 0000:01:00.0 on minor 0
