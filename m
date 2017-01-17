From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Tue, 17 Jan 2017 17:26:22 +0000
Message-ID: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On the currently available kernels (4.4.43 and 4.9.4) my X is broken, probably due to what's behind this kernel warning:
```
Jan 17 17:49:03 steveej-laptop kernel: ------------[ cut here ]------------
Jan 17 17:49:03 steveej-laptop kernel: WARNING: CPU: 1 PID: 35 at /tmp/nix-build-linux-4.4.43.drv-0/linux-4.4.43/drivers/gpu/drm/i915/intel_pm.c:3603 skl_update_other_pipe_wm+0x1ba/0x1c0 [i915]()
Jan 17 17:49:03 steveej-laptop kernel: WARN_ON(!wm_changed)
Jan 17 17:49:03 steveej-laptop kernel: Modules linked in: nls_iso8859_1 nls_cp437 vfat fat btusb btrtl btbcm btintel bluetooth snd_usb_audio cdc_ether usbnet r8152 efi_pstore snd_usbmidi_lib pstore mousedev mii snd_rawmidi joydev snd_seq
Jan 17 17:49:03 steveej-laptop kernel:  snd_timer agpgart arc4 shpchp nvram rfkill i2c_algo_bit fb_sys_fops ecb snd wmi syscopyarea ppp_mppe sysfillrect ppp_generic soundcore sysimgblt slhc led_class battery ac i2c_core thermal loop tpm_
Jan 17 17:49:03 steveej-laptop kernel: CPU: 1 PID: 35 Comm: kworker/1:1 Tainted: G           O    4.4.43 #1-NixOS
Jan 17 17:49:03 steveej-laptop kernel: Hardware name: LENOVO 20ETCTO1WW/20ETCTO1WW, BIOS R00ET47W (1.22 ) 09/18/2016
Jan 17 17:49:03 steveej-laptop kernel: Workqueue: events output_poll_execute [drm_kms_helper]
Jan 17 17:49:03 steveej-laptop kernel:  0000000000000000 ffff88042f51f7a8 ffffffff812d2053 ffff88042f51f7f0
Jan 17 17:49:03 steveej-laptop kernel:  ffffffffc0954d90 ffff88042f51f7e0 ffffffff810720c2 ffff8800b14fc000
Jan 17 17:49:03 steveej-laptop kernel:  ffff88042f51f90c ffff8800b14fb000 0000000000000000 ffff88042f51f878
Jan 17 17:49:03 steveej-laptop kernel: Call Trace:
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff812d2053>] dump_stack+0x63/0x90
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff810720c2>] warn_slowpath_common+0x82/0xc0
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff8107214c>] warn_slowpath_fmt+0x4c/0x50
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc0891b5a>] skl_update_other_pipe_wm+0x1ba/0x1c0 [i915]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc0891d92>] skl_update_wm+0x232/0x720 [i915]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc091fb2b>] ? intel_dp_aux_transfer+0xdb/0x1e0 [i915]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc08962be>] intel_update_watermarks+0x1e/0x30 [i915]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc08fd7d0>] haswell_crtc_enable+0x370/0x860 [i915]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc09062ca>] ? intel_frontbuffer_flush+0x6a/0x80 [i915]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc08f9484>] intel_atomic_commit+0x474/0x13c0 [i915]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc06ccebe>] ? drm_atomic_check_only+0x18e/0x590 [drm]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc06ccc67>] ? drm_atomic_add_affected_connectors+0x27/0xf0 [drm]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc06cd2f7>] drm_atomic_commit+0x37/0x60 [drm]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc0701f8f>] restore_fbdev_mode+0x22f/0x260 [drm_kms_helper]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc0704133>] drm_fb_helper_restore_fbdev_mode_unlocked+0x33/0x80 [drm_kms_helper]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc07041ad>] drm_fb_helper_set_par+0x2d/0x50 [drm_kms_helper]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc07040b2>] drm_fb_helper_hotplug_event+0xd2/0x120 [drm_kms_helper]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc09107de>] intel_fbdev_output_poll_changed+0x1e/0x30 [i915]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc06f75e7>] drm_kms_helper_hotplug_event+0x27/0x30 [drm_kms_helper]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffffc06f77e7>] output_poll_execute+0x197/0x1e0 [drm_kms_helper]
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff81089115>] process_one_work+0x165/0x480
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff8108966f>] worker_thread+0x23f/0x4c0
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff81509dc1>] ? __schedule+0x2f1/0x960
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff81089430>] ? process_one_work+0x480/0x480
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff81089430>] ? process_one_work+0x480/0x480
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff8108f449>] kthread+0xc9/0xe0
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff8108f380>] ? kthread_create_on_node+0x180/0x180
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff8150e4bf>] ret_from_fork+0x3f/0x70
Jan 17 17:49:03 steveej-laptop kernel:  [<ffffffff8108f380>] ? kthread_create_on_node+0x180/0x180
Jan 17 17:49:03 steveej-laptop kernel: ---[ end trace f1ae7ac5e0f72a8e ]---
```
I have a local profile that I built on 2016-12-12 which works and uses kernel 4.8.12. I don't like depending on this old build though, which every NixOS user should understand.

It would be good to have the most recent xf86-video-intel driver available instead of using the release which is 2 years old. I've seen that files in `pkgs/servers/x11/xorg/...` are partially generated and therefore not straight-forward to change.

### Steps to reproduce
Run latest unstable on a laptop that uses the i915 driver.

## Technical details
* System: nixos-17.03pre99010.e9109b1
* Nix version: 1.11.4
* Nixpkgs version: nixos-unstable-small e9109b1b979d8ce9385431b38d0f2eda693cbaf3
```
$ lspci | grep VGA
00:02.0 VGA compatible controller: Intel Corporation HD Graphics 520 (rev 07)
```
---
Actions:
- [x] Test modesetting instead of intel driver
    It works. The behavior with external screens is different. In order to get the screens connected to the docking station (lenovo pro dock) I had to adjust the BIOS video settings and set the initial screen to "display on dock".
- [ ] Document to choose modesetting over intel
- [ ] Update intel driver to use git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21953
