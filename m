From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 12:19:50 +0000
Message-ID: <26250.c305173100@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305173100
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting... (guess it didn't work properly after all)

    $ glxinfo 
    name of display: :0.0
    libGL error: unable to load driver: swrast_dri.so
    libGL error: failed to load driver: swrast
    X Error of failed request:  GLXBadContext
      Major opcode of failed request:  155 (GLX)
      Minor opcode of failed request:  6 (X_GLXIsDirect)
      Serial number of failed request:  48
      Current serial number in output stream:  47

`glxgears` fails too (no gears is displayed)

Looking in `journalctl --boot 0` I find:

    May 31 11:54:24 nixos systemd-modules-load[422]: Failed to find module 'nvidia-uvm'
    ... snip ...
    May 31 11:54:26 nixos kernel: nvidia: loading out-of-tree module taints kernel.
    May 31 11:54:26 nixos kernel: nvidia: module license 'NVIDIA' taints kernel.
    May 31 11:54:26 nixos kernel: Disabling lock debugging due to kernel taint
    May 31 11:54:26 nixos kernel: vgaarb: device changed decodes: PCI:0000:01:00.0,olddecodes=io+mem,decodes=none:owns=io+mem
    May 31 11:54:26 nixos kernel: [drm] Initialized nvidia-drm 0.0.0 20150116 for 0000:01:00.0 on minor
    May 31 11:54:26 nixos kernel: NVRM: loading NVIDIA UNIX x86 Kernel Module  304.135  Tue Jan 17 14:54:17 PST 2017

I don't find anything suspicious in  `/var/log/X.0.log` (https://ctrlv.it/id/31283/3322473375)

    $ lsmod | grep nvidia
    nvidia              10330112  31
    drm                   249856  3 nvidia
    i2c_core               49152  2 nvidia,drm
    agpgart                32768  4 nvidia,intel_agp,intel_gtt,drm
