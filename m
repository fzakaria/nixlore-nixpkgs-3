From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Radeon RX 5700XT "(EE) No devices detected"
Date: Mon, 16 Mar 2020 20:21:02 +0000
Message-ID: <80815.c599740903@nixpkgs.nixlore.dev>
In-Reply-To: <80815@nixpkgs.nixlore.dev>
References: <80815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80815#issuecomment-599740903
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @lukego 

Just wanted to mention that I don't have this issue with 5700xt on the current nixos-unstable 

`Linux monad 5.5.9 #1-NixOS SMP Thu Mar 12 06:18:49 UTC 2020 x86_64 GNU/Linux`

One thing I noticed from your logs: my xserver never loads the amdgpu module, only:

```
LoadModule: "ati"
LoadModule: "fbdev"
LoadModule: "glamoregl"
LoadModule: "glx"
LoadModule: "modesetting"
LoadModule: "vesa"
LoadModule: "evdev"
LoadModule: "fb"
```

I have `videoDrivers = []` set

display-manager logs: https://jb55.com/s/a0f6324e10da9de3.txt

syslog:
```
[    0.000000] Command line: BOOT_IMAGE=(hd0)//root/nixos/@/boot/kernels/rz59bgmbni45fsn4lw15i3kk55zb3ghx-linux-5.5.9-bzImage systemConfig=/nix/store/hjffaz6199hhxnh59xmk3dcb3fbwpd2s-nixos-system-monad-20.09.git.05410d470ed init=/nix/store/hjffaz6199hhxnh59xmk3dcb3fbwpd2s-nixos-system-monad-20.09.git.05410d470ed/init amdgpu.gpu_recovery=1 loglevel=4
[    0.000000] Kernel command line: BOOT_IMAGE=(hd0)//root/nixos/@/boot/kernels/rz59bgmbni45fsn4lw15i3kk55zb3ghx-linux-5.5.9-bzImage systemConfig=/nix/store/hjffaz6199hhxnh59xmk3dcb3fbwpd2s-nixos-system-monad-20.09.git.05410d470ed init=/nix/store/hjffaz6199hhxnh59xmk3dcb3fbwpd2s-nixos-system-monad-20.09.git.05410d470ed/init amdgpu.gpu_recovery=1 loglevel=4
[   33.044305] [drm] amdgpu kernel modesetting enabled.
[   33.044463] amdgpu 0000:26:00.0: vgaarb: deactivate vga console
[   33.069563] amdgpu 0000:26:00.0: No more image in the PCI ROM
[   33.069616] amdgpu 0000:26:00.0: VRAM: 8176M 0x0000008000000000 - 0x00000081FEFFFFFF (8176M used)
[   33.069617] amdgpu 0000:26:00.0: GART: 512M 0x0000000000000000 - 0x000000001FFFFFFF
[   33.069687] [drm] amdgpu: 8176M of VRAM memory ready
[   33.069689] [drm] amdgpu: 8176M of GTT memory ready.
[   33.806276] amdgpu: [powerplay] use vbios provided pptable
[   33.806355] amdgpu: [powerplay] smu driver if version = 0x00000033, smu fw if version = 0x00000035, smu fw version = 0x002a2f84 (42.47.132)
[   33.806355] amdgpu: [powerplay] SMU driver if version not matched
[   33.850474] amdgpu: [powerplay] SMU is initialized successfully!
[   33.865756] snd_hda_intel 0000:26:00.1: bound 0000:26:00.0 (ops amdgpu_dm_audio_component_bind_ops [amdgpu])
[   33.940926] fbcon: amdgpudrmfb (fb0) is primary device
[   34.309868] amdgpu 0000:26:00.0: fb0: amdgpudrmfb frame buffer device
[   34.317299] amdgpu 0000:26:00.0: ring 0(gfx_0.0.0) uses VM inv eng 4 on hub 0
[   34.317301] amdgpu 0000:26:00.0: ring 1(comp_1.0.0) uses VM inv eng 5 on hub 0
[   34.317302] amdgpu 0000:26:00.0: ring 2(comp_1.1.0) uses VM inv eng 6 on hub 0
[   34.317303] amdgpu 0000:26:00.0: ring 3(comp_1.2.0) uses VM inv eng 7 on hub 0
[   34.317304] amdgpu 0000:26:00.0: ring 4(comp_1.3.0) uses VM inv eng 8 on hub 0
[   34.317305] amdgpu 0000:26:00.0: ring 5(comp_1.0.1) uses VM inv eng 9 on hub 0
[   34.317306] amdgpu 0000:26:00.0: ring 6(comp_1.1.1) uses VM inv eng 10 on hub 0
[   34.317307] amdgpu 0000:26:00.0: ring 7(comp_1.2.1) uses VM inv eng 11 on hub 0
[   34.317308] amdgpu 0000:26:00.0: ring 8(comp_1.3.1) uses VM inv eng 12 on hub 0
[   34.317309] amdgpu 0000:26:00.0: ring 9(kiq_2.1.0) uses VM inv eng 13 on hub 0
[   34.317310] amdgpu 0000:26:00.0: ring 10(sdma0) uses VM inv eng 14 on hub 0
[   34.317311] amdgpu 0000:26:00.0: ring 11(sdma1) uses VM inv eng 15 on hub 0
[   34.317312] amdgpu 0000:26:00.0: ring 12(vcn_dec) uses VM inv eng 4 on hub 1
[   34.317313] amdgpu 0000:26:00.0: ring 13(vcn_enc0) uses VM inv eng 5 on hub 1
[   34.317314] amdgpu 0000:26:00.0: ring 14(vcn_enc1) uses VM inv eng 6 on hub 1
[   34.317315] amdgpu 0000:26:00.0: ring 15(vcn_jpeg) uses VM inv eng 7 on hub 1
[   34.317445] [drm] Initialized amdgpu 3.36.0 20150101 for 0000:26:00.0 on minor 0
```
