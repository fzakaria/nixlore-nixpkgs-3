From: "Serendipia2" <Serendipia2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: gpu artifacts when opening interface (nvidia nouveau)
Date: Thu, 17 Dec 2026 11:47:44 +0000
Message-ID: <598347.c7804921805@nixpkgs.nixlore.dev>
In-Reply-To: <598347@nixpkgs.nixlore.dev>
References: <598347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598347#issuecomment-7804921805
X-GitHub-Login: Serendipia2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217114744.x3zPf0_lnzN-rsh57zO707xJQdSnLrsU8c2k8Oq_4_k@z>

Well, it is not orca-slicer. Sorry for the confusion. 

I had activated in KDE to launch orca-slicer with the Dedicated GPU (Nvidia) and that caused issues. I tested already.

If I launch `orca-slicer` it does work fine. If I do `DRI_PRIME=1 orca-slicer` it happens as in the video. I tested freecad and acts exactly the same.
The command `freecad` works fine, the command `DRI_PRIME=1 freecad` has a similar scrambling image as the video shown above (sorry I dont send another because it is a pain to transform into something that can be uploaded here.

So the problem is not orca-slicer, it is opening things with nouveau driver.

```
nix shell nixpkgs#inxi -c inxi -Gxx
inxi -Gxx
lspci -nnk | grep -A4 -Ei 'VGA|3D|Display'
uname -a
journalctl -b -k --no-pager | grep -iE 'nouveau|drm|gpu|firmware|error|fail'


Graphics:
  Message: No PCI device data found.
  Device-1: N/A driver: uvcvideo type: USB rev: 2.0 speed: 480 Mb/s lanes: 1
    bus-ID: 3-8:4 chip-ID: 5986:0400
  Display: wayland server: X.org v: 1.21.1.25 with: Xwayland v: 24.1.15
    compositor: kwin_wayland driver: N/A display-ID: 1 screens: 1
  Screen-1: 0 s-res: 1920x1080
  Monitor-1: eDP-1 res: 1920x1080 hz: 60 dpi: 166 diag: 337mm (13.27")
  API: EGL Message: EGL data requires eglinfo. Check --recommends.
  Info: Tools: de: kscreen-console,kscreen-doctor x11: xprop,xrandr
The program 'inxi' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p inxi
Linux nixos 7.3.7 #1-NixOS SMP PREEMPT_DYNAMIC @1796039807 x86_64 Toybox
dic 17 10:25:47 nixos kernel: Spectre V2 : Enabling Restricted Speculation for firmware calls
dic 17 10:25:47 nixos kernel: ACPI: [Firmware Bug]: BIOS _OSI(Linux) query ignored
dic 17 10:25:47 nixos kernel: ACPI: bus type drm_connector registered
dic 17 10:25:47 nixos kernel: simple-framebuffer simple-framebuffer.0: [drm] Registered 1 planes with drm panic
dic 17 10:25:47 nixos kernel: [drm] Initialized simpledrm 1.0.0 for simple-framebuffer.0 on minor 0
dic 17 10:25:47 nixos kernel: simple-framebuffer simple-framebuffer.0: [drm] fb0: simpledrmdrmfb frame buffer device
dic 17 10:25:47 nixos kernel: RAS: Correctable Errors collector initialized.
dic 17 10:25:47 nixos kernel: autofs4: module verification failed: signature and/or required key missing - tainting kernel
dic 17 10:25:47 nixos kernel: ata1.00: supports DRM functions and may not be fully accessible
dic 17 10:25:47 nixos kernel: ata1.00: supports DRM functions and may not be fully accessible
dic 17 10:25:50 nixos systemd[1]: Load Kernel Module drm skipped, unmet condition check ConditionKernelModuleLoaded=!drm
dic 17 10:25:50 nixos systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
dic 17 10:25:51 nixos kernel: RAPL PMU: hw unit of domain pp1-gpu 2^-14 Joules
dic 17 10:25:51 nixos kernel: Bluetooth: hci0: Intel Bluetooth firmware file: intel/ibt-hw-37.7.10-fw-1.80.1.2d.d.bseq
dic 17 10:25:52 nixos kernel: spi-nor spi0.0: probe with driver spi-nor failed with error -22
dic 17 10:25:52 nixos kernel: spi-nor spi0.1: probe with driver spi-nor failed with error -22
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: enabling device (0006 -> 0007)
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: NVIDIA GK106 (0e6220a1)
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: bios: version 80.06.5b.00.05
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: fb: 2048 MiB GDDR5
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: bus: MMIO write of 000115c0 FAULT at 100c10 [ PRIVRING ]
dic 17 10:25:53 nixos kernel: i915 0000:00:02.0: [drm] Found haswell (device ID 0416) integrated display version 7.00 stepping N/A
dic 17 10:25:53 nixos kernel: iwlwifi 0000:03:00.0: loaded firmware version 17.bfb58538.0 7260-17.ucode op_mode iwlmvm
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: drm: VRAM: 2048 MiB
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: drm: GART: 1048576 MiB
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: drm: Pointer to TMDS table not found
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: drm: MM: using COPY for buffer copies
dic 17 10:25:53 nixos kernel: [drm] Initialized nouveau 1.4.3 for 0000:01:00.0 on minor 1
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: [drm] No compatible format found
dic 17 10:25:53 nixos kernel: nouveau 0000:01:00.0: [drm] Cannot find any crtc or sizes
dic 17 10:25:53 nixos kernel: i915 0000:00:02.0: [drm] Registered 3 planes with drm panic
dic 17 10:25:53 nixos kernel: [drm] Initialized i915 1.6.0 for 0000:00:02.0 on minor 2
dic 17 10:25:53 nixos kernel: ACPI: video: [Firmware Bug]: ACPI(PEGP) defines _DOD but not _DOS
dic 17 10:25:53 nixos kernel: fbcon: i915drmfb (fb0) is primary device
dic 17 10:25:55 nixos kernel: i915 0000:00:02.0: [drm] fb0: i915drmfb frame buffer device
dic 17 10:26:05 nixos kernel: ACPI: \_SB_.PCI0.PEG0.PEGP: failed to evaluate _DSM
dic 17 10:26:10 nixos kernel: nouveau 0000:01:00.0: Enabling HDA controller
dic 17 10:26:10 nixos kernel: nouveau 0000:01:00.0: bus: MMIO write of 000115c0 FAULT at 100c10 [ PRIVRING ]
dic 17 10:26:19 nixos kernel: ACPI: \_SB_.PCI0.PEG0.PEGP: failed to evaluate _DSM
dic 17 10:26:45 nixos kernel: nouveau 0000:01:00.0: Enabling HDA controller
dic 17 10:26:45 nixos kernel: nouveau 0000:01:00.0: bus: MMIO write of 000115c0 FAULT at 100c10 [ PRIVRING ]
dic 17 10:26:46 nixos kernel: nouveau 0000:01:00.0: Direct firmware load for nouveau/nve6_fuc084 failed with error -2
dic 17 10:26:46 nixos kernel: nouveau 0000:01:00.0: Direct firmware load for nouveau/nve6_fuc084d failed with error -2
dic 17 10:26:46 nixos kernel: nouveau 0000:01:00.0: msvld: unable to load firmware data
dic 17 10:26:46 nixos kernel: nouveau 0000:01:00.0: msvld: init failed, -19
dic 17 10:27:01 nixos kernel: ACPI: \_SB_.PCI0.PEG0.PEGP: failed to evaluate _DSM
dic 17 10:29:07 nixos kernel: nouveau 0000:01:00.0: Enabling HDA controller
dic 17 10:29:07 nixos kernel: nouveau 0000:01:00.0: bus: MMIO write of 000115c0 FAULT at 100c10 [ PRIVRING ]
dic 17 10:29:21 nixos kernel: ACPI: \_SB_.PCI0.PEG0.PEGP: failed to evaluate _DSM
dic 17 10:30:14 nixos kernel: nouveau 0000:01:00.0: Enabling HDA controller
dic 17 10:30:14 nixos kernel: nouveau 0000:01:00.0: bus: MMIO write of 000115c0 FAULT at 100c10 [ PRIVRING ]
dic 17 10:30:33 nixos kernel: ACPI: \_SB_.PCI0.PEG0.PEGP: failed to evaluate _DSM
dic 17 10:31:50 nixos kernel: nouveau 0000:01:00.0: Enabling HDA controller
dic 17 10:31:50 nixos kernel: nouveau 0000:01:00.0: bus: MMIO write of 000115c0 FAULT at 100c10 [ PRIVRING ]
dic 17 10:32:06 nixos kernel: ACPI: \_SB_.PCI0.PEG0.PEGP: failed to evaluate _DSM
dic 17 10:47:03 nixos kernel: nouveau 0000:01:00.0: Enabling HDA controller
dic 17 10:47:03 nixos kernel: nouveau 0000:01:00.0: bus: MMIO write of 000115c0 FAULT at 100c10 [ PRIVRING ]
dic 17 10:47:09 nixos kernel: ACPI: \_SB_.PCI0.PEG0.PEGP: failed to evaluate _DSM
dic 17 10:51:53 nixos kernel: orcaslicer_main[4946]: segfault at 5fc8 ip 0000618f898f801b sp 00007ffe1d5113f0 error 4 in .orca-slicer-wrapped[160101b,618f8870b000+278e000] likely on CPU 3 (core 3, socket 0)
```
