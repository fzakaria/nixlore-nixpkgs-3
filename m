From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Sat, 21 May 2016 13:51:24 +0000
Message-ID: <15005.c220778896@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-220778896
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

during boot I am also seeing this backtrace (which only happens when vbox is enabled):
```
[    8.893508] ------------[ cut here ]------------
[    8.893515] WARNING: CPU: 3 PID: 630 at /tmp/nix-build-linux-4.4.10.drv-0/linux-4.4.10/kernel/memremap.c:65 memremap+0x9f/0x110()
[    8.893517] memremap attempted on mixed range 0x0000000000000000 size: 0x0
[    8.893518] Modules linked in: brcmutil btusb cfg80211 snd_soc_skl(+) btrtl btbcm snd_soc_skl_ipc btintel efivars(+) pstore zlib_deflate snd_soc_sst_ipc snd_soc_sst_dsp bluetooth dw_dmac_core snd_hda_ext_core snd_hda_core rtsx_pci_ms memstick rfkill snd_soc_core drm_kms_helper snd_compress ac97_bus snd_pcm_dmaengine drm idma64 virt_dma shpchp i2c_algo_bit syscopyarea mei_me sysfillrect sysimgblt fb_sys_fops mei intel_lpss_pci fan processor_thermal_device thermal intel_soc_dts_iosf iosf_mbi wmi i2c_hid snd_pcm_oss i2c_core snd_mixer_oss snd_pcm snd_timer snd pinctrl_sunrisepoint int3403_thermal pinctrl_intel soundcore int340x_thermal_zone video intel_lpss_acpi intel_lpss int3400_thermal tpm_tis button acpi_als tun kfifo_buf acpi_pad battery acpi_thermal_rel fjes tpm industrialio nf_conntrack_ftp ac
[    8.893555]  nf_conntrack processor arc4 ecb ppp_mppe ppp_generic slhc loop cpufreq_ondemand vboxnetflt(O) vboxnetadp(O) vboxdrv(O) kvm_intel kvm irqbypass efivarfs ip_tables x_tables ipv6 autofs4 ext4 crc16 mbcache jbd2 dm_crypt usbhid hid ahci libahci libata scsi_mod xhci_pci rtsx_pci_sdmmc xhci_hcd mmc_core atkbd usbcore libps2 aesni_intel aes_x86_64 lrw gf128mul glue_helper ablk_helper cryptd crc32c_intel nvme rtsx_pci usb_common rtc_cmos i8042 serio intel_agp intel_gtt agpgart dm_mod
[    8.893584] CPU: 3 PID: 630 Comm: systemd-udevd Tainted: G           O    4.4.10 #1-NixOS
[    8.893586] Hardware name: Dell Inc. XPS 13 9350/0VM5NC, BIOS 1.3.3 03/01/2016
[    8.893587]  0000000000000000 ffff8804660b79e0 ffffffff812bfbee ffff8804660b7a28
[    8.893590]  ffffffff81720fc0 ffff8804660b7a18 ffffffff8106e5b2 0000000000000000
[    8.893592]  0000000000000001 000000000000000f 0000000000000009 ffffffffa0befec0
[    8.893597] Call Trace:
[    8.893603]  [<ffffffff812bfbee>] dump_stack+0x63/0x85
[    8.893607]  [<ffffffff8106e5b2>] warn_slowpath_common+0x82/0xc0
[    8.893610]  [<ffffffff8106e63c>] warn_slowpath_fmt+0x4c/0x50
[    8.893614]  [<ffffffff81353bff>] ? acpi_evaluate_object+0x222/0x234
[    8.893616]  [<ffffffff8115187f>] memremap+0x9f/0x110
[    8.893621]  [<ffffffffa0bec844>] skl_nhlt_init+0x64/0xa0 [snd_soc_skl]
[    8.893624]  [<ffffffffa0beb602>] skl_probe+0x252/0x5c0 [snd_soc_skl]
[    8.893627]  [<ffffffff812fd4c5>] local_pci_probe+0x45/0xa0
[    8.893630]  [<ffffffff81235a99>] ? sysfs_do_create_link_sd.isra.2+0x69/0xb0
[    8.893632]  [<ffffffff812fe89b>] pci_device_probe+0xdb/0x130
[    8.893635]  [<ffffffff813cb0c7>] driver_probe_device+0x1f7/0x310
[    8.893637]  [<ffffffff813cb264>] __driver_attach+0x84/0x90
[    8.893639]  [<ffffffff813cb1e0>] ? driver_probe_device+0x310/0x310
[    8.893641]  [<ffffffff813c9174>] bus_for_each_dev+0x64/0xa0
[    8.893643]  [<ffffffff813ca98e>] driver_attach+0x1e/0x20
[    8.893645]  [<ffffffff813ca5c1>] bus_add_driver+0x1b1/0x220
[    8.893647]  [<ffffffffa0bf2000>] ? 0xffffffffa0bf2000
[    8.893649]  [<ffffffff813cbaf0>] driver_register+0x60/0xe0
[    8.893652]  [<ffffffff812fce2c>] __pci_register_driver+0x4c/0x50
[    8.893656]  [<ffffffffa0bf201e>] skl_driver_init+0x1e/0x20 [snd_soc_skl]
[    8.893659]  [<ffffffff81002109>] do_one_initcall+0x99/0x1e0
[    8.893662]  [<ffffffff811a7fa8>] ? kmem_cache_alloc_trace+0x38/0x150
[    8.893664]  [<ffffffff81152096>] do_init_module+0x5f/0x1c3
[    8.893668]  [<ffffffff810e37ff>] load_module+0x1f5f/0x2370
[    8.893670]  [<ffffffff810e0320>] ? __symbol_put+0x50/0x50
[    8.893674]  [<ffffffff810e3d23>] SYSC_init_module+0x113/0x130
[    8.893676]  [<ffffffff810e3dee>] SyS_init_module+0xe/0x10
[    8.893679]  [<ffffffff814ef9ee>] entry_SYSCALL_64_fastpath+0x12/0x6d
[    8.893692] ---[ end trace 05762e63115a0023 ]---
```
