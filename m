From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stopping display-manager leads to black screen on 15.09
Date: Thu, 10 Sep 2015 07:27:45 +0000
Message-ID: <9755.c139137929@nixpkgs.nixlore.dev>
In-Reply-To: <9755@nixpkgs.nixlore.dev>
References: <9755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9755#issuecomment-139137929
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I get that too. And when I switch back from terminal, X crashes.

Using Intel, kernel 4.1, and external monitor.
```
[47070.549076] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47070.550074] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47070.551070] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47070.552059] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47070.552558] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47070.553057] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47070.555809] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47070.559749] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47070.560742] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47089.095046] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47089.096090] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47089.097123] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47089.098153] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47089.101078] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47089.105482] [drm:gen8_irq_handler [i915]] *ERROR* The master control interrupt lied (SDE)!
[47095.239906] ------------[ cut here ]------------
[47095.239924] WARNING: CPU: 2 PID: 762 at /tmp/nix-build-linux-4.1.6.drv-0/linux-4.1.6/drivers/gpu/drm/i915/intel_dp.c:140 intel_dp_max_link_bw.isra.7+0x31/0x60 [i915]()
[47095.239925] invalid max DP link bw val 0, using 1.62Gbps
[47095.239926] Modules linked in: ctr ccm fuse af_packet cmac rfcomm bnep snd_hda_codec_hdmi snd_hda_codec_realtek snd_hda_codec_generic ext2 mbcache uvcvideo videobuf2_vmalloc videobuf2_memops btusb btbcm videobuf2_core btintel joydev bluetooth mousedev v4l2_common cdc_mbim cdc_wdm cdc_acm crc16 videodev cdc_ncm usbnet crc32_pclmul mii iwlmvm ghash_clmulni_intel coretemp mac80211 crct10dif_pclmul intel_powerclamp x86_pkg_temp_thermal snd_pcm_oss evdev i915 snd_mixer_oss mac_hid intel_gtt drm_kms_helper serio_raw psmouse arc4 iwlwifi drm thermal cfg80211 ecb tpm_tis wmi battery ac snd_hda_intel agpgart tpm video i2c_algo_bit snd_hda_controller i2c_core snd_hda_codec e1000e snd_hda_core button snd_hwdep shpchp mei_me snd_pcm ptp processor mei snd_timer lpc_ich pps_core thermal_sys ppp_mppe ppp_generic
[47095.239958]  slhc loop cpufreq_ondemand vboxnetflt(O) vboxnetadp(O) vboxdrv(O) thinkpad_acpi nvram hwmon rfkill snd soundcore kvm_intel kvm ipv6 autofs4 atkbd libps2 aesni_intel aes_x86_64 lrw gf128mul glue_helper ablk_helper cryptd sd_mod xhci_pci rtc_cmos i8042 serio unix crc32c_generic crc32c_intel btrfs zlib_deflate xor raid6_pq hid_lenovo led_class ums_realtek usb_storage hid_generic ohci_hcd usbhid hid uhci_hcd ahci libahci libata scsi_mod ehci_pci ehci_hcd xhci_hcd usbcore usb_common dm_crypt dm_mod
[47095.239984] CPU: 2 PID: 762 Comm: X Tainted: G        W  O    4.1.6 #1-NixOS
[47095.239985] Hardware name: LENOVO 20BS006BSC/20BS006BSC, BIOS N14ET25W (1.03 ) 12/01/2014
[47095.239986]  ffffffffa0bddc90 ffff8800b591f958 ffffffff814cca34 0000000000000007
[47095.239988]  ffff8800b591f9a8 ffff8800b591f998 ffffffff8106d2ca 0000000000000000
[47095.239990]  0000000000000000 ffffffffa0bc86e8 ffff88021ff08000 ffff8800b591fa98
[47095.239992] Call Trace:
[47095.239998]  [<ffffffff814cca34>] dump_stack+0x45/0x57
[47095.240001]  [<ffffffff8106d2ca>] warn_slowpath_common+0x8a/0xc0
[47095.240004]  [<ffffffff8106d346>] warn_slowpath_fmt+0x46/0x50
[47095.240012]  [<ffffffffa0b9bc41>] intel_dp_max_link_bw.isra.7+0x31/0x60 [i915]
[47095.240019]  [<ffffffffa0b9d3ea>] intel_dp_common_rates+0x3a/0x100 [i915]
[47095.240026]  [<ffffffffa0a1c458>] ? drm_crtc_get_hv_timing+0x48/0x80 [drm]
[47095.240033]  [<ffffffffa0b9da18>] intel_dp_compute_config+0xb8/0x7b0 [i915]
[47095.240040]  [<ffffffffa0b97418>] intel_ddi_compute_config+0x48/0xa0 [i915]
[47095.240048]  [<ffffffffa0b7bbea>] intel_modeset_compute_config+0x6da/0x10c0 [i915]
[47095.240056]  [<ffffffffa0b820f0>] intel_crtc_set_config+0x780/0x1040 [i915]
[47095.240063]  [<ffffffffa0a1ddc6>] drm_mode_set_config_internal+0x66/0x100 [drm]
[47095.240069]  [<ffffffffa0a2227b>] drm_mode_setcrtc+0x25b/0x610 [drm]
[47095.240074]  [<ffffffffa0a129e5>] drm_ioctl+0x1a5/0x6a0 [drm]
[47095.240077]  [<ffffffff811cd410>] do_vfs_ioctl+0x2e0/0x4e0
[47095.240080]  [<ffffffff811bb3a5>] ? __sb_end_write+0x35/0x70
[47095.240082]  [<ffffffff811b9022>] ? vfs_write+0x182/0x1b0
[47095.240084]  [<ffffffff811cd691>] SyS_ioctl+0x81/0xa0
[47095.240087]  [<ffffffff814d236e>] system_call_fastpath+0x12/0x71
[47095.240088] ---[ end trace d6567219f70e6fb3 ]---
```
