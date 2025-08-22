From: "chachoCL" <chachoCL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Fri, 22 Aug 2025 00:28:55 +0000
Message-ID: <36392.c3212562571@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-3212562571
X-GitHub-Login: chachoCL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have a similar problem. after suspend the integrated screen work

<pre>[ 2.107325] stage-1-init: [Thu Aug 21 23:28:54 UTC 2025] loading module i915...
[ 2.391382] i915 0000:00:02.0: [drm] Found ALDERLAKE_P (device ID 46a3) display version 13.00 stepping D0
[ 2.418145] i915 0000:00:02.0: vgaarb: deactivate vga console
[ 2.418189] i915 0000:00:02.0: [drm] Using Transparent Hugepages
[ 2.418570] i915 0000:00:02.0: vgaarb: VGA decodes changed: olddecodes=io+mem,decodes=none:owns=io+mem
[ 2.422007] i915 0000:00:02.0: [drm] Finished loading DMC firmware i915/adlp_dmc.bin (v2.20)
[ 2.430252] i915 0000:00:02.0: [drm] [ENCODER:249:DDI B/PHY B] unusable PPS, disabling eDP
[ 2.437129] i915 0000:00:02.0: [drm] GT0: GuC firmware i915/adlp_guc_70.bin version 70.44.1
[ 2.437134] i915 0000:00:02.0: [drm] GT0: HuC firmware i915/tgl_huc.bin version 7.9.3
[ 2.451622] i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
[ 2.452533] i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
[ 2.452534] i915 0000:00:02.0: [drm] GT0: GUC: SLPC enabled
[ 2.453020] i915 0000:00:02.0: [drm] GT0: GUC: RC enabled
[ 2.463132] [drm] Initialized i915 1.6.0 for 0000:00:02.0 on minor 1
[ 2.500601] fbcon: i915drmfb (fb0) is primary device
[ 4.588671] i915 0000:00:02.0: [drm] *ERROR* Failed to write source OUI
[ 14.237885] i915 0000:00:02.0: [drm] fb0: i915drmfb frame buffer device
[ 16.150672] i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x60
[ 18.050377] i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
[ 18.208952] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound 0000:00:02.0 (ops i915_hdcp_ops [i915])
[ 19.993719] snd_hda_intel 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])
[ 20.936672] i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x60
[ 22.854672] i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
[ 26.645673] i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x60
[ 28.562672] i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92
[ 60.042042] i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x60
[ 61.965139] i915 0000:00:02.0: [drm] *ERROR* Failed to read DPCD register 0x92</pre>

reboot with the screen working

<pre>
[    0.000000] Command line: initrd=\EFI\nixos\krhfmcbdrvs0b8hchhfa14dqdm0rl405-initrd-linux-6.12.41-initrd.efi init=/nix/store/fxqj43bbwcq81arhd0bghb09xxw3r3c9-nixos-system-nixos-25.05.20250815.ad7196a/init i915.force_probe=46a3 i915.enable_psr=0 i915.force_probe=* i915.edp_vswing=2 loglevel=4 lsm=landlock,yama,bpf nvidia-drm.modeset=1 nvidia-drm.fbdev=1 nvidia.NVreg_PreserveVideoMemoryAllocations=1
[    0.047241] Kernel command line: initrd=\EFI\nixos\krhfmcbdrvs0b8hchhfa14dqdm0rl405-initrd-linux-6.12.41-initrd.efi init=/nix/store/fxqj43bbwcq81arhd0bghb09xxw3r3c9-nixos-system-nixos-25.05.20250815.ad7196a/init i915.force_probe=46a3 i915.enable_psr=0 i915.force_probe=* i915.edp_vswing=2 loglevel=4 lsm=landlock,yama,bpf nvidia-drm.modeset=1 nvidia-drm.fbdev=1 nvidia.NVreg_PreserveVideoMemoryAllocations=1
[    2.531591] stage-1-init: [Thu Aug 21 23:50:35 UTC 2025] loading module i915...
[    2.798889] i915 0000:00:02.0: [drm] Found ALDERLAKE_P (device ID 46a3) display version 13.00 stepping D0
[    2.824154] i915 0000:00:02.0: vgaarb: deactivate vga console
[    2.824202] i915 0000:00:02.0: [drm] Using Transparent Hugepages
[    2.824566] i915 0000:00:02.0: vgaarb: VGA decodes changed: olddecodes=io+mem,decodes=none:owns=io+mem
[    2.826504] i915 0000:00:02.0: [drm] Finished loading DMC firmware i915/adlp_dmc.bin (v2.20)
[    2.837536] i915 0000:00:02.0: [drm] [ENCODER:249:DDI B/PHY B] unusable PPS, disabling eDP
[    2.844414] i915 0000:00:02.0: [drm] GT0: GuC firmware i915/adlp_guc_70.bin version 70.44.1
[    2.844418] i915 0000:00:02.0: [drm] GT0: HuC firmware i915/tgl_huc.bin version 7.9.3
[    2.860549] i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
[    2.861365] i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
[    2.861366] i915 0000:00:02.0: [drm] GT0: GUC: SLPC enabled
[    2.861820] i915 0000:00:02.0: [drm] GT0: GUC: RC enabled
[    2.864470] [drm] Initialized i915 1.6.0 for 0000:00:02.0 on minor 1
[    2.899565] fbcon: i915drmfb (fb0) is primary device
[    4.145396] i915 0000:00:02.0: [drm] fb0: i915drmfb frame buffer device
[    8.141156] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound 0000:00:02.0 (ops i915_hdcp_ops [i915])
[    8.171667] snd_hda_intel 0000:00:1f.3: bound 0000:00:02.0 (ops i915_audio_component_bind_ops [i915])</pre>
