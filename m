From: "washort" <washort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] AMDGPU-PRO 17.40 -> 18.03 for use with 4.18 kernel
Date: Tue, 18 Sep 2018 02:11:40 +0000
Message-ID: <46765.c422230045@nixpkgs.nixlore.dev>
In-Reply-To: <46765@nixpkgs.nixlore.dev>
References: <46765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46765#issuecomment-422230045
X-GitHub-Login: washort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed that and a couple other files whose names changed. Here's my crash log:
```
[  1271.962] (II) Loading /nix/store/l4prff86s7hxskj1ppv92fsn7yj8p218-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so
[  1271.962] (II) Module amdgpu: vendor="X.Org Foundation"
[  1271.962] 	compiled for 1.19.6, module version = 18.0.99
[  1271.962] 	Module class: X.Org Video Driver
[  1271.962] 	ABI class: X.Org Video Driver, version 23.0
[  1271.962] (II) AMDGPU: Driver for AMD Radeon:
	All GPUs supported by the amdgpu kernel driver
[  1271.962] (II) AMDGPU(0): [KMS] Kernel modesetting enabled.
[  1271.963] (II) AMDGPU(0): AMDGPU DDX hybrid version: 18.30.2.15
[  1271.963] (II) AMDGPU(0): AMDGPU kernel module hybrid version: 18.30.2.15
[  1271.963] (II) AMDGPU(0): Creating default Display subsection in Screen section
	"Screen-amdgpu[0]" for depth/fbbpp 24/32
[  1271.963] (==) AMDGPU(0): Depth 24, (--) framebuffer bpp 32
[  1271.963] (II) AMDGPU(0): Pixel depth = 24 bits stored in 4 bytes (32 bpp pixmaps)
[  1271.963] (==) AMDGPU(0): Default visual is TrueColor
[  1271.963] (==) AMDGPU(0): RGB weight 888
[  1271.963] (II) AMDGPU(0): Using 8 bits per RGB (8 bit DAC)
[  1271.963] (--) AMDGPU(0): Chipset: "Unknown AMD Radeon GPU" (ChipID = 0x683d)
[  1271.963] (II) Loading sub module "fb"
[  1271.963] (II) LoadModule: "fb"
[  1271.966] (II) Loading /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/lib/xorg/modules/libfb.so
[  1271.966] (II) Module fb: vendor="X.Org Foundation"
[  1271.966] 	compiled for 1.19.6, module version = 1.0.0
[  1271.966] 	ABI class: X.Org ANSI C Emulation, version 0.4
[  1271.966] (II) Loading sub module "dri2"
[  1271.966] (II) LoadModule: "dri2"
[  1271.966] (II) Module "dri2" already built-in
[  1271.969] (II) Loading sub module "glamoregl"
[  1271.969] (II) LoadModule: "glamoregl"
[  1271.972] (II) Loading /nix/store/l4prff86s7hxskj1ppv92fsn7yj8p218-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/libglamoregl.so
[  1271.975] (II) Module glamoregl: vendor="X.Org Foundation"
[  1271.975] 	compiled for 1.19.6, module version = 1.0.0
[  1271.975] 	ABI class: X.Org ANSI C Emulation, version 0.4
[  1271.975] (II) glamor: OpenGL accelerated X.org driver based.
[  1272.038] (II) glamor: EGL version 1.4:
[  1272.055] (II) AMDGPU(0): glamor detected, initialising EGL layer.
[  1272.055] (==) AMDGPU(0): TearFree property default: auto
[  1272.055] (II) AMDGPU(0): KMS Pageflipping: enabled
[  1272.078] (II) AMDGPU(0): Output DisplayPort-0 has no monitor section
[  1272.089] (II) AMDGPU(0): Output DisplayPort-1 has no monitor section
[  1272.090] (II) AMDGPU(0): Output HDMI-A-0 has no monitor section
[  1272.098] (II) AMDGPU(0): Output DVI-I-0 has no monitor section
[  1272.121] (II) AMDGPU(0): EDID for output DisplayPort-0
[  1272.132] (II) AMDGPU(0): EDID for output DisplayPort-1
[  1272.132] (II) AMDGPU(0): Manufacturer: DEL  Model: a0ec  Serial#: 826824524
[  1272.132] (II) AMDGPU(0): Year: 2018  Week: 15
[  1272.132] (II) AMDGPU(0): EDID Version: 1.4
[  1272.132] (II) AMDGPU(0): Digital Display Input
[  1272.132] (II) AMDGPU(0): 10 bits per channel
[  1272.132] (II) AMDGPU(0): Digital interface is DisplayPort
[  1272.132] (II) AMDGPU(0): Max Image Size [cm]: horiz.: 61  vert.: 35
[  1272.132] (II) AMDGPU(0): Gamma: 2.20
[  1272.132] (II) AMDGPU(0): DPMS capabilities: Off
[  1272.132] (II) AMDGPU(0): Supported color encodings: RGB 4:4:4 YCrCb 4:4:4 YCrCb 4:2:2
[  1272.132] (II) AMDGPU(0): Default color space is primary color space
[  1272.132] (II) AMDGPU(0): First detailed timing is preferred mode
[  1272.132] (II) AMDGPU(0): Preferred mode is native pixel format and refresh rate
[  1272.132] (II) AMDGPU(0): redX: 0.640 redY: 0.330   greenX: 0.300 greenY: 0.600
[  1272.132] (II) AMDGPU(0): blueX: 0.150 blueY: 0.060   whiteX: 0.313 whiteY: 0.329
[  1272.132] (II) AMDGPU(0): Supported established timings:
[  1272.132] (II) AMDGPU(0): 720x400@70Hz
[  1272.132] (II) AMDGPU(0): 640x480@60Hz
[  1272.132] (II) AMDGPU(0): 640x480@75Hz
[  1272.132] (II) AMDGPU(0): 800x600@60Hz
[  1272.132] (II) AMDGPU(0): 800x600@75Hz
[  1272.132] (II) AMDGPU(0): 1024x768@60Hz
[  1272.132] (II) AMDGPU(0): 1024x768@75Hz
[  1272.132] (II) AMDGPU(0): 1280x1024@75Hz
[  1272.132] (II) AMDGPU(0): Manufacturer's mask: 0
[  1272.132] (II) AMDGPU(0): Supported standard timings:
[  1272.132] (II) AMDGPU(0): #0: hsize: 1152  vsize 864  refresh: 75  vid: 20337
[  1272.132] (II) AMDGPU(0): #1: hsize: 1280  vsize 1024  refresh: 60  vid: 32897
[  1272.132] (II) AMDGPU(0): #2: hsize: 1600  vsize 900  refresh: 60  vid: 49321
[  1272.132] (II) AMDGPU(0): #3: hsize: 1600  vsize 1200  refresh: 60  vid: 16553
[  1272.132] (II) AMDGPU(0): #4: hsize: 1920  vsize 1080  refresh: 60  vid: 49361
[  1272.132] (II) AMDGPU(0): #5: hsize: 2048  vsize 1280  refresh: 60  vid: 225
[  1272.132] (II) AMDGPU(0): #6: hsize: 1920  vsize 1200  refresh: 60  vid: 209
[  1272.132] (II) AMDGPU(0): Supported detailed timing:
[  1272.132] (II) AMDGPU(0): clock: 533.2 MHz   Image Size:  609 x 349 mm
[  1272.132] (II) AMDGPU(0): h_active: 3840  h_sync: 3888  h_sync_end 3920 h_blank_end 4000 h_border: 0
[  1272.132] (II) AMDGPU(0): v_active: 2160  v_sync: 2163  v_sync_end 2168 v_blanking: 2222 v_border: 0
[  1272.132] (II) AMDGPU(0): Serial No: 4K8X78481HWL
[  1272.132] (II) AMDGPU(0): Monitor name: DELL U2718Q
[  1272.132] (II) AMDGPU(0): Ranges: V min: 49 V max: 86 Hz, H min: 10 H max: 137 kHz, PixClock max 545 MHz
[  1272.132] (II) AMDGPU(0): Supported detailed timing:
[  1272.132] (II) AMDGPU(0): clock: 241.5 MHz   Image Size:  609 x 349 mm
[  1272.132] (II) AMDGPU(0): h_active: 2560  h_sync: 2608  h_sync_end 2640 h_blank_end 2720 h_border: 0
[  1272.132] (II) AMDGPU(0): v_active: 1440  v_sync: 1443  v_sync_end 1448 v_blanking: 1481 v_border: 0
[  1272.132] (II) AMDGPU(0): Supported detailed timing:
[  1272.132] (II) AMDGPU(0): clock: 262.8 MHz   Image Size:  609 x 349 mm
[  1272.132] (II) AMDGPU(0): h_active: 3840  h_sync: 3888  h_sync_end 3920 h_blank_end 4000 h_border: 0
[  1272.132] (II) AMDGPU(0): v_active: 2160  v_sync: 2163  v_sync_end 2168 v_blanking: 2191 v_border: 0
[  1272.132] (II) AMDGPU(0): Supported detailed timing:
[  1272.132] (II) AMDGPU(0): clock: 533.2 MHz   Image Size:  609 x 349 mm
[  1272.132] (II) AMDGPU(0): h_active: 3840  h_sync: 3888  h_sync_end 3920 h_blank_end 4000 h_border: 0
[  1272.132] (II) AMDGPU(0): v_active: 2160  v_sync: 2163  v_sync_end 2168 v_blanking: 2222 v_border: 0
[  1272.132] (II) AMDGPU(0): Supported detailed timing:
[  1272.132] (II) AMDGPU(0): clock: 148.5 MHz   Image Size:  609 x 349 mm
[  1272.132] (II) AMDGPU(0): h_active: 1920  h_sync: 2008  h_sync_end 2052 h_blank_end 2200 h_border: 0
[  1272.132] (II) AMDGPU(0): v_active: 1080  v_sync: 1082  v_sync_end 1087 v_blanking: 1125 v_border: 0
[  1272.132] (II) AMDGPU(0): Supported detailed timing:
[  1272.132] (II) AMDGPU(0): clock: 58.2 MHz   Image Size:  609 x 349 mm
[  1272.132] (II) AMDGPU(0): h_active: 2048  h_sync: 2096  h_sync_end 2128 h_blank_end 2208 h_border: 0
[  1272.132] (II) AMDGPU(0): v_active: 1080  v_sync: 1083  v_sync_end 1093 v_blanking: 1099 v_border: 0
[  1272.132] (II) AMDGPU(0): Number of EDID sections to follow: 1
[  1272.132] (II) AMDGPU(0): EDID (in hex):
[  1272.132] (II) AMDGPU(0): 	00ffffffffffff0010aceca04c574831
[  1272.132] (II) AMDGPU(0): 	0f1c0104b53d23783eee95a3544c9926
[  1272.132] (II) AMDGPU(0): 	0f5054a54b00714f8180a9c0a940d1c0
[  1272.132] (II) AMDGPU(0): 	e100d10001014dd000a0f0703e803020
[  1272.132] (II) AMDGPU(0): 	3500615d2100001a000000ff00344b38
[  1272.132] (II) AMDGPU(0): 	58373834383148574c0a000000fc0044
[  1272.132] (II) AMDGPU(0): 	454c4c205532373138510a20000000fd
[  1272.132] (II) AMDGPU(0): 	0031560a8936000a20202020202001c8
[  1272.132] (II) AMDGPU(0): 	02031df150101f200514041312110302
[  1272.132] (II) AMDGPU(0): 	161507060123091f0783010000565e00
[  1272.132] (II) AMDGPU(0): 	a0a0a0295030203500615d2100001aa3
[  1272.132] (II) AMDGPU(0): 	6600a0f0701f8030203500615d210000
[  1272.132] (II) AMDGPU(0): 	1a4dd000a0f0703e8030203500615d21
[  1272.132] (II) AMDGPU(0): 	00001a023a801871382d40582c250061
[  1272.132] (II) AMDGPU(0): 	5d2100001ebf1600a08038134030203a
[  1272.132] (II) AMDGPU(0): 	00615d2100001a00000000000000004a
[  1272.132] (II) AMDGPU(0): Printing probed modes for output DisplayPort-1
[  1272.133] (II) AMDGPU(0): Modeline "3840x2160"x60.0  533.25  3840 3888 3920 4000  2160 2163 2168 2222 +hsync -vsync (133.3 kHz eP)
[  1272.133] (II) AMDGPU(0): Modeline "3840x2160"x30.0  262.75  3840 3888 3920 4000  2160 2163 2168 2191 +hsync -vsync (65.7 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "2560x1440"x60.0  241.50  2560 2608 2640 2720  1440 1443 1448 1481 +hsync -vsync (88.8 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "2048x1280"x60.0  221.28  2048 2192 2416 2784  1280 1281 1284 1325 -hsync +vsync (79.5 kHz)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1200"x59.9  193.25  1920 2056 2256 2592  1200 1203 1209 1245 -hsync +vsync (74.6 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "2048x1080"x24.0   58.23  2048 2096 2128 2208  1080 1083 1093 1099 +hsync -vsync (26.4 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1082 1087 1125 +hsync +vsync (67.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080"x50.0  148.50  1920 2448 2492 2640  1080 1084 1089 1125 +hsync +vsync (56.2 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080"x59.9  148.35  1920 2008 2052 2200  1080 1084 1089 1125 +hsync +vsync (67.4 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080i"x60.0   74.25  1920 2008 2052 2200  1080 1084 1094 1125 interlace +hsync +vsync (33.8 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080i"x50.0   74.25  1920 2448 2492 2640  1080 1084 1094 1125 interlace +hsync +vsync (28.1 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080"x24.0   74.25  1920 2558 2602 2750  1080 1084 1089 1125 +hsync +vsync (27.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080i"x59.9   74.18  1920 2008 2052 2200  1080 1084 1094 1125 interlace +hsync +vsync (33.7 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1920x1080"x24.0   74.18  1920 2558 2602 2750  1080 1084 1089 1125 +hsync +vsync (27.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1600x1200"x60.0  162.00  1600 1664 1856 2160  1200 1201 1204 1250 +hsync +vsync (75.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1600x900"x60.0  108.00  1600 1624 1704 1800  900 901 904 1000 +hsync +vsync (60.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1280x1024"x75.0  135.00  1280 1296 1440 1688  1024 1025 1028 1066 +hsync +vsync (80.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1280x1024"x60.0  108.00  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (64.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1152x864"x75.0  108.00  1152 1216 1344 1600  864 865 868 900 +hsync +vsync (67.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1280x720"x60.0   74.25  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1280x720"x50.0   74.25  1280 1720 1760 1980  720 725 730 750 +hsync +vsync (37.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1280x720"x59.9   74.18  1280 1390 1430 1650  720 725 730 750 +hsync +vsync (45.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1024x768"x75.0   78.75  1024 1040 1136 1312  768 769 772 800 +hsync +vsync (60.0 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "800x600"x75.0   49.50  800 816 896 1056  600 601 604 625 +hsync +vsync (46.9 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "720x576"x50.0   27.00  720 732 796 864  576 581 586 625 -hsync -vsync (31.2 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "720x576i"x50.0   13.50  720 732 795 864  576 580 586 625 interlace -hsync -vsync (15.6 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "720x480"x60.0   27.03  720 736 798 858  480 489 495 525 -hsync -vsync (31.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "720x480"x59.9   27.00  720 736 798 858  480 489 495 525 -hsync -vsync (31.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "720x480i"x60.0   13.51  720 739 801 858  480 488 494 525 interlace -hsync -vsync (15.8 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "720x480i"x59.9   13.50  720 739 801 858  480 488 494 525 interlace -hsync -vsync (15.7 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "640x480"x75.0   31.50  640 656 720 840  480 481 484 500 -hsync -vsync (37.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "640x480"x60.0   25.20  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
[  1272.133] (II) AMDGPU(0): Modeline "720x400"x70.1   28.32  720 738 846 900  400 412 414 449 -hsync +vsync (31.5 kHz e)
[  1272.134] (II) AMDGPU(0): EDID for output HDMI-A-0
[  1272.142] (II) AMDGPU(0): EDID for output DVI-I-0
[  1272.142] (II) AMDGPU(0): Output DisplayPort-0 disconnected
[  1272.142] (II) AMDGPU(0): Output DisplayPort-1 connected
[  1272.142] (II) AMDGPU(0): Output HDMI-A-0 disconnected
[  1272.142] (II) AMDGPU(0): Output DVI-I-0 disconnected
[  1272.142] (II) AMDGPU(0): Using exact sizes for initial modes
[  1272.142] (II) AMDGPU(0): Output DisplayPort-1 using initial mode 3840x2160 +0+0
[  1272.142] (II) AMDGPU(0): mem size init: gart size :3e648b000 vram size: s:3de59000 visible:2e6c2c00
[  1272.142] (II) AMDGPU(0): Video RAM: 1014116 kByte
[  1272.142] (==) AMDGPU(0): DPI set to (96, 96)
[  1272.142] (==) AMDGPU(0): Using gamma correction (1.0, 1.0, 1.0)
[  1272.142] (II) Loading sub module "ramdac"
[  1272.142] (II) LoadModule: "ramdac"
[  1272.142] (II) Module "ramdac" already built-in
[  1272.142] (--) Depth 24 pixmap format is 32 bpp
[  1272.142] (II) AMDGPU(0): [DRI2] Setup complete
[  1272.142] (II) AMDGPU(0): [DRI2]   DRI driver: radeonsi
[  1272.142] (II) AMDGPU(0): [DRI2]   VDPAU driver: radeonsi
[  1272.142] (II) AMDGPU(0): Front buffer pitch: 15360 bytes
[  1272.142] (II) AMDGPU(0): SYNC extension fences enabled
[  1272.142] (II) AMDGPU(0): Present extension enabled
[  1272.142] (==) AMDGPU(0): DRI3 enabled
[  1272.142] (==) AMDGPU(0): Backing store enabled
[  1272.142] (II) AMDGPU(0): Direct rendering enabled
[  1272.143] (WW) glamor0: Failed to get GLSL version
[  1272.143] (EE) AMDGPU(0): Failed to initialize glamor.
[  1272.143] (EE) AMDGPU(0): Acceleration initialization failed
[  1272.143] (II) AMDGPU(0): 2D and 3D acceleration disabled
[  1272.143] (==) AMDGPU(0): DPMS enabled
[  1272.143] (==) AMDGPU(0): Silken mouse enabled
[  1272.143] (II) AMDGPU(0): RandR 1.2 enabled, ignore the following RandR disabled message.
[  1272.143] (--) RandR disabled
[  1272.151] (II) AIGLX: enabled GLX_MESA_copy_sub_buffer
[  1272.151] (II) AIGLX: enabled GLX_ARB_create_context
[  1272.151] (II) AIGLX: enabled GLX_ARB_create_context_profile
[  1272.151] (II) AIGLX: enabled GLX_EXT_create_context_es2_profile
[  1272.151] (II) AIGLX: enabled GLX_INTEL_swap_event
[  1272.151] (II) AIGLX: enabled GLX_SGI_swap_control and GLX_MESA_swap_control
[  1272.151] (II) AIGLX: enabled GLX_EXT_framebuffer_sRGB
[  1272.151] (II) AIGLX: enabled GLX_ARB_fbconfig_float
[  1272.151] (II) AIGLX: GLX_EXT_texture_from_pixmap backed by buffer objects
[  1272.151] (II) AIGLX: Loaded and initialized radeonsi
[  1272.151] (II) GLX: Initialized DRI2 GL provider for screen 0
[  1272.152] (EE) 
[  1272.152] (EE) Backtrace:
[  1272.152] (EE) 0: /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/bin/X (OsSigHandler+0x29) [0x59e5f9]
[  1272.152] (EE) 1: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libpthread.so.0 (funlockfile+0x50) [0x7f3d3b242f5f]
[  1272.152] (EE) 2: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (gsignal+0x100) [0x7f3d3a406be0]
[  1272.153] (EE) 3: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (abort+0x141) [0x7f3d3a407dc1]
[  1272.153] (EE) 4: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (__assert_fail_base+0x117) [0x7f3d3a3ff6e7]
[  1272.153] (EE) 5: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (__assert_fail+0x42) [0x7f3d3a3ff792]
[  1272.153] (EE) 6: /nix/store/l4prff86s7hxskj1ppv92fsn7yj8p218-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x7cdc) [0x7f3d34b9107e]
[  1272.153] (EE) 7: /nix/store/l4prff86s7hxskj1ppv92fsn7yj8p218-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x7d3d) [0x7f3d34b9112d]
[  1272.153] (EE) 8: /nix/store/l4prff86s7hxskj1ppv92fsn7yj8p218-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x8057) [0x7f3d34b91788]
[  1272.153] (EE) 9: /nix/store/l4prff86s7hxskj1ppv92fsn7yj8p218-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x80cd) [0x7f3d34b9185a]
[  1272.154] (EE) 10: /nix/store/l4prff86s7hxskj1ppv92fsn7yj8p218-amdgpu-pro-18.30-4.18.7/lib/xorg/modules/drivers/amdgpu_drv.so (_init+0x8ade) [0x7f3d34b92a85]
[  1272.154] (EE) 11: /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/bin/X (xf86CrtcCreateScreenResources+0x2e) [0x4ace8e]
[  1272.154] (EE) 12: /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/bin/X (dix_main+0x275) [0x43d955]
[  1272.154] (EE) 13: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6 (__libc_start_main+0xee) [0x7f3d3a3f3b8e]
[  1272.154] (EE) 14: /nix/store/1ni4aai81ch7qn21gj4gpq3gs4hckii5-xorg-server-1.19.6/bin/X (_start+0x2a) [0x4277da]
```
