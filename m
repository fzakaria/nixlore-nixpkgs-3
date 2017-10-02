From: "troilusc" <troilusc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Mon, 02 Oct 2017 09:07:51 +0000
Message-ID: <24711.c333479902@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-333479902
X-GitHub-Login: troilusc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It says `nvidia_drm` is blacklisted, not sure why?

Related kernel log.
```
Oct 02 20:00:52 nixos kernel: nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  384.90  Tue Sep 19 17:05:19 PDT 2017
Oct 02 20:00:52 nixos systemd-modules-load[568]: Inserted module 'nvidia_uvm'
Oct 02 20:00:52 nixos systemd-modules-load[568]: Inserted module 'nvidia_modeset'
```
```
Oct 02 20:00:52 nixos kernel: nvidia: loading out-of-tree module taints kernel.
Oct 02 20:00:52 nixos kernel: nvidia: module license 'NVIDIA' taints kernel.
Oct 02 20:00:52 nixos kernel: Disabling lock debugging due to kernel taint
Oct 02 20:00:52 nixos kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 247
Oct 02 20:00:52 nixos kernel: nvidia 0000:01:00.0: enabling device (0006 -> 0007)
Oct 02 20:00:52 nixos kernel: NVRM: loading NVIDIA UNIX x86_64 Kernel Module  384.90  Tue Sep 19 19:17:35 PDT 2017 (using threaded interrupts)
Oct 02 20:00:52 nixos kernel: [drm] Initialized
Oct 02 20:00:52 nixos kernel: EFI Variables Facility v0.08 2004-May-17
Oct 02 20:00:52 nixos kernel: snd_hda_codec_realtek hdaudioC1D0: autoconfig for ALC282: line_outs=1 (0x14/0x0/0x0/0x0/0x0) type:speaker
Oct 02 20:00:52 nixos kernel: snd_hda_codec_realtek hdaudioC1D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
Oct 02 20:00:52 nixos kernel: snd_hda_codec_realtek hdaudioC1D0:    hp_outs=1 (0x21/0x0/0x0/0x0/0x0)
Oct 02 20:00:52 nixos kernel: snd_hda_codec_realtek hdaudioC1D0:    mono: mono_out=0x0
Oct 02 20:00:52 nixos kernel: snd_hda_codec_realtek hdaudioC1D0:    inputs:
Oct 02 20:00:52 nixos kernel: snd_hda_codec_realtek hdaudioC1D0:      Mic=0x19
Oct 02 20:00:52 nixos kernel: snd_hda_codec_realtek hdaudioC1D0:      Internal Mic=0x12
Oct 02 20:00:52 nixos kernel: audit: type=1130 audit(1506934852.269:10): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/bcn47ghpfd9rwmfh606skjcq39p42y5f-systemd-234/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Oct 02 20:00:52 nixos kernel: nvidia-uvm: Loaded the UVM driver in 8 mode, major device number 246
Oct 02 20:00:52 nixos kernel: input: HDA Digital PCBeep as /devices/pci0000:00/0000:00:1b.0/sound/card1/input9
Oct 02 20:00:52 nixos kernel: input: HDA Intel PCH Headphone as /devices/pci0000:00/0000:00:1b.0/sound/card1/input10
Oct 02 20:00:52 nixos audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/bcn47ghpfd9rwmfh606skjcq39p42y5f-systemd-234/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Oct 02 20:00:52 nixos systemd-modules-load[568]: Inserted module 'ppp_mppe'
Oct 02 20:00:52 nixos systemd-modules-load[568]: Inserted module 'snd_pcm_oss'
Oct 02 20:00:52 nixos systemd[1]: Started Flush Journal to Persistent Storage.
Oct 02 20:00:52 nixos kernel: nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  384.90  Tue Sep 19 17:05:19 PDT 2017
Oct 02 20:00:52 nixos systemd-modules-load[568]: Inserted module 'nvidia_uvm'
Oct 02 20:00:52 nixos systemd-modules-load[568]: Inserted module 'nvidia_modeset'
Oct 02 20:00:52 nixos systemd-modules-load[568]: Module 'nvidia_drm' is blacklisted
Oct 02 20:00:52 nixos kernel: bbswitch: version 0.8
Oct 02 20:00:52 nixos kernel: bbswitch: Found integrated VGA device 0000:00:02.0: \_SB_.PCI0.GFX0
Oct 02 20:00:52 nixos kernel: bbswitch: Found discrete VGA device 0000:01:00.0: \_SB_.PCI0.RP05.PXSX
Oct 02 20:00:52 nixos kernel: bbswitch: failed to evaluate \_SB_.PCI0.RP05.PXSX._DSM {0xF8,0xD8,0x86,0xA4,0xDA,0x0B,0x1B,0x47,0xA7,0x2B,0x60,0x42,0xA6,0xB5,0xBE,0xE0} 0x100 0x0 {0x00,0x00,0x00,0x00}: AE_NOT_FOUND
Oct 02 20:00:52 nixos kernel: bbswitch: failed to evaluate \_SB_.PCI0.RP05.PXSX._DSM {0xA0,0xA0,0x95,0x9D,0x60,0x00,0x48,0x4D,0xB3,0x4D,0x7E,0x5F,0xEA,0x12,0x9F,0xD4} 0x102 0x0 {0x00,0x00,0x00,0x00}: AE_NOT_FOUND
Oct 02 20:00:52 nixos kernel: ACPI Warning: \_SB.PCI0.GFX0._DSM: Argument #4 type mismatch - Found [Buffer], ACPI requires [Package] (20160831/nsarguments-95)
Oct 02 20:00:52 nixos kernel: bbswitch: No suitable _DSM call found.
```
All kernel log
[https://gist.github.com/troilusc/a8de2ef151abb47875191e953d2a3f20.js](url)
