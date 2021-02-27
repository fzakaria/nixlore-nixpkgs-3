From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sat, 27 Feb 2021 07:19:36 +0000
Message-ID: <85039.c787020864@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-787020864
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly for my own reference
here's the apparent result of running the equivalent of the `rasdaemon-edac` and `rasdaemon-aer` tests on my workstation

rasdaemon-edac
command: `sudo edac-tests`

dmesg
```
[ 1270.140728] Generating 1 CE fake error to 0.0.0 to test core handling. NOTE: this won't test the driver-specific decoding logic.
[ 1270.140773] ------------[ cut here ]------------
[ 1270.140773] WARNING: CPU: 13 PID: 32108 at drivers/edac/edac_mc.c:996 edac_raw_mc_handle_error+0x3be/0x410 [edac_core]
[ 1270.140781] Modules linked in: nfnetlink af_packet xt_CHECKSUM xt_MASQUERADE ipt_REJECT nf_reject_ipv4 ip6table_mangle iptable_mangle ip6table_nat iptable_nat nf_nat xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 ip6t_rpfilter ipt_rpfilter ip6table_raw iptable_raw xt_pkttype nf_log_ipv6 nf_log_ipv4 nf_log_common xt_LOG xt_tcpudp amdgpu snd_hda_codec_realtek snd_hda_codec_generic iommu_v2 ledtrig_audio snd_hda_codec_hdmi gpu_sched drm_ttm_helper snd_usb_audio btusb ttm snd_hda_intel ip6table_filter btrtl snd_intel_dspcfg ip6_tables btbcm nls_iso8859_1 btintel intel_rapl_msr nls_cp437 drm_kms_helper wmi_bmof snd_hda_codec sch_fq_codel snd_usbmidi_lib vfat iptable_filter snd_rawmidi fat snd_hda_core deflate snd_seq_device drm mc atkbd bluetooth sp5100_tco watchdog libps2 snd_hwdep intel_rapl_common serio crc32_pclmul ghash_clmulni_intel aesni_intel snd_pcm crypto_simd r8169 cryptd agpgart glue_helper snd_timer i2c_algo_bit fb_sys_fops syscopyarea realtek ecdh_generic sysfillrect
[ 1270.140818]  efi_pstore mdio_devres snd rfkill sysimgblt input_leds rapl mousedev evdev led_class pstore k10temp libphy i2c_piix4 backlight joydev mac_hid soundcore ecc crc16 libaes wmi gpio_amdpt pinctrl_amd gpio_generic tiny_power_button button acpi_cpufreq loop tap macvlan bridge stp llc tun kvm_amd kvm irqbypass efivarfs ip_tables x_tables autofs4 sd_mod hid_logitech_hidpp hid_logitech_dj hid_generic usbhid hid ahci libahci libata xhci_pci xhci_pci_renesas xhci_hcd nvme scsi_mod nvme_core t10_pi crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common rtc_cmos dm_mod btrfs blake2b_generic libcrc32c crc32c_generic crc32c_intel xor raid6_pq msr jc42 i2c_core nct6775 hwmon_vid pcspkr usbmon usbcore usb_common amd64_edac_mod edac_mce_amd edac_core [last unloaded: cpuid]
[ 1270.140855] CPU: 13 PID: 32108 Comm: edac-tests Not tainted 5.11.0 #1-NixOS
[ 1270.140857] Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./B450M Pro4, BIOS P3.60 07/31/2019
[ 1270.140859] RIP: 0010:edac_raw_mc_handle_error+0x3be/0x410 [edac_core]
[ 1270.140863] Code: ff ff 01 93 74 ff ff ff e8 cf 20 00 00 85 c0 74 e0 e9 20 3f 00 00 ba 00 00 08 00 e9 ad fd ff ff ba 00 00 00 02 e9 a3 fd ff ff <0f> 0b 48 c7 87 28 02 00 00 01 00 00 00 31 c0 e9 54 fc ff ff 48 8b
[ 1270.140865] RSP: 0018:ffffb1418a3ffda0 EFLAGS: 00010246
[ 1270.140867] RAX: 0000000000000000 RBX: ffff9f7540f02c38 RCX: 0000000000000001
[ 1270.140869] RDX: 0000000000000000 RSI: ffffffffc03b9f36 RDI: ffff9f7540f02c38
[ 1270.140870] RBP: 0000000000000002 R08: 0000000000000001 R09: 0000000000000000
[ 1270.140871] R10: ffffffffffffffff R11: ffff9f7540f02c49 R12: ffff9f7540f02c4a
[ 1270.140872] R13: ffff9f7540eb6c00 R14: ffffffffffffffff R15: ffffffffffffffff
[ 1270.140873] FS:  00007fdb0c195740(0000) GS:ffff9f7c3eb40000(0000) knlGS:0000000000000000
[ 1270.140874] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[ 1270.140875] CR2: 000000000062f808 CR3: 00000002cfed4000 CR4: 00000000003506e0
[ 1270.140877] Call Trace:
[ 1270.140881]  edac_mc_handle_error+0x376/0x4e0 [edac_core]
[ 1270.140885]  edac_fake_inject_write+0xc3/0xd0 [edac_core]
[ 1270.140890]  full_proxy_write+0x53/0x80
[ 1270.140894]  vfs_write+0xc3/0x270
[ 1270.140897]  ksys_write+0x5f/0xe0
[ 1270.140899]  do_syscall_64+0x33/0x40
[ 1270.140902]  entry_SYSCALL_64_after_hwframe+0x44/0xa9
[ 1270.140905] RIP: 0033:0x7fdb0c285123
[ 1270.140907] Code: 0c 00 f7 d8 64 89 02 48 c7 c0 ff ff ff ff eb b3 0f 1f 80 00 00 00 00 64 8b 04 25 18 00 00 00 85 c0 75 14 b8 01 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 55 c3 0f 1f 40 00 41 54 49 89 d4 55 48 89 f5
[ 1270.140909] RSP: 002b:00007ffcd22b9398 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
[ 1270.140910] RAX: ffffffffffffffda RBX: 0000000000000001 RCX: 00007fdb0c285123
[ 1270.140911] RDX: 0000000000000001 RSI: 00000000005d5c08 RDI: 0000000000000001
[ 1270.140912] RBP: 00000000005d5c08 R08: 000000000000000a R09: 0000000000000003
[ 1270.140913] R10: 00000000000001b6 R11: 0000000000000246 R12: 0000000000000001
[ 1270.140914] R13: 00007fdb0c353520 R14: 00007fdb0c353720 R15: 0000000000000001
[ 1270.140916] ---[ end trace 3e346679d70668a4 ]---
[ 1270.140933] EDAC MC0: 1 CE FAKE ERROR on unknown memory (csrow:0 channel:0 page:0x0 offset:0x0 grain:1 syndrome:0x0 - for EDAC testing only)
[ 1270.150577] Generating 1 CE fake error to 0.1.0 to test core handling. NOTE: this won't test the driver-specific decoding logic.
[ 1270.150658] EDAC MC0: 1 CE FAKE ERROR on unknown memory (csrow:0 channel:1 page:0x0 offset:0x0 grain:1 syndrome:0x0 - for EDAC testing only)
[ 1270.162029] Generating 1 CE fake error to 1.0.0 to test core handling. NOTE: this won't test the driver-specific decoding logic.
[ 1270.162078] EDAC MC0: 1 CE FAKE ERROR on unknown memory (csrow:1 channel:0 page:0x0 offset:0x0 grain:1 syndrome:0x0 - for EDAC testing only)
[ 1270.171291] Generating 1 CE fake error to 1.1.0 to test core handling. NOTE: this won't test the driver-specific decoding logic.
[ 1270.171344] EDAC MC0: 1 CE FAKE ERROR on unknown memory (csrow:1 channel:1 page:0x0 offset:0x0 grain:1 syndrome:0x0 - for EDAC testing only)
[ 1270.183838] Generating 1 CE fake error to 2.0.0 to test core handling. NOTE: this won't test the driver-specific decoding logic.
[ 1270.183860] EDAC MC0: 1 CE FAKE ERROR on mc#0csrow#2channel#0 (csrow:2 channel:0 page:0x0 offset:0x0 grain:64 syndrome:0x0 - for EDAC testing only)
[ 1270.192965] Generating 1 CE fake error to 2.1.0 to test core handling. NOTE: this won't test the driver-specific decoding logic.
[ 1270.192977] EDAC MC0: 1 CE FAKE ERROR on mc#0csrow#2channel#1 (csrow:2 channel:1 page:0x0 offset:0x0 grain:64 syndrome:0x0 - for EDAC testing only)
[ 1270.205225] Generating 1 CE fake error to 3.0.0 to test core handling. NOTE: this won't test the driver-specific decoding logic.
[ 1270.205243] EDAC MC0: 1 CE FAKE ERROR on mc#0csrow#3channel#0 (csrow:3 channel:0 page:0x0 offset:0x0 grain:64 syndrome:0x0 - for EDAC testing only)
[ 1270.214501] Generating 1 CE fake error to 3.1.0 to test core handling. NOTE: this won't test the driver-specific decoding logic.
[ 1270.214517] EDAC MC0: 1 CE FAKE ERROR on mc#0csrow#3channel#1 (csrow:3 channel:1 page:0x0 offset:0x0 grain:64 syndrome:0x0 - for EDAC testing only)
```
ras-mc-ctl --errors
```
Memory controller events:
1 2021-02-27 03:09:05 +0100 1 Corrected error(s): FAKE ERROR at unknown memory location: 0:0:0:0, addr 0, grain 0, syndrome 0 for EDAC testing only
2 2021-02-27 03:09:05 +0100 1 Corrected error(s): FAKE ERROR at unknown memory location: 0:0:1:0, addr 0, grain 0, syndrome 0 for EDAC testing only
3 2021-02-27 03:09:05 +0100 1 Corrected error(s): FAKE ERROR at unknown memory location: 0:1:0:0, addr 0, grain 0, syndrome 0 for EDAC testing only
4 2021-02-27 03:09:05 +0100 1 Corrected error(s): FAKE ERROR at unknown memory location: 0:1:1:0, addr 0, grain 0, syndrome 0 for EDAC testing only
5 2021-02-27 03:09:05 +0100 1 Corrected error(s): FAKE ERROR at mc#0csrow#2channel#0 location: 0:2:0:0, addr 0, grain 6, syndrome 0 for EDAC testing only
6 2021-02-27 03:09:05 +0100 1 Corrected error(s): FAKE ERROR at mc#0csrow#2channel#1 location: 0:2:1:0, addr 0, grain 6, syndrome 0 for EDAC testing only
7 2021-02-27 03:09:05 +0100 1 Corrected error(s): FAKE ERROR at mc#0csrow#3channel#0 location: 0:3:0:0, addr 0, grain 6, syndrome 0 for EDAC testing only
8 2021-02-27 03:09:05 +0100 1 Corrected error(s): FAKE ERROR at mc#0csrow#3channel#1 location: 0:3:1:0, addr 0, grain 6, syndrome 0 for EDAC testing only

No PCIe AER errors.

# rest of output omitted by me (has some unrelated disk errors ¯\_(ツ)_/¯)
```
rasdaemon-aer
command: `sudo aer-inject --id=02:00.0 /nix/store/0gp14jkwxrb4b6l531mwfnnv102a6hhd-aer-inject-9bd5e2c/examples/mixed-corr-nonfatal`

dmesg
```
[18717.040467] pcieport 0000:00:01.3: aer_inject: Injecting errors 00000040/00008000 into device 0000:02:00.0
[18717.040485] pcieport 0000:00:01.3: AER: Corrected error received: 0000:02:00.0
[18717.040493] xhci_hcd 0000:02:00.0: PCIe Bus Error: severity=Corrected, type=Data Link Layer, (Receiver ID)
[18717.040494] xhci_hcd 0000:02:00.0:   device [1022:43d5] error status/mask=00000040/00002000
[18717.040496] xhci_hcd 0000:02:00.0:    [ 6] BadTLP
[18717.040512] pcieport 0000:00:01.3: AER: Uncorrected (Non-Fatal) error received: 0000:02:00.0
[18717.040519] xhci_hcd 0000:02:00.0: PCIe Bus Error: severity=Uncorrected (Non-Fatal), type=Transaction Layer, (Completer ID)
[18717.040522] xhci_hcd 0000:02:00.0:   device [1022:43d5] error status/mask=00008000/00000000
[18717.040524] xhci_hcd 0000:02:00.0:    [15] CmpltAbrt
[18717.040526] xhci_hcd 0000:02:00.0: AER:   TLP Header: 00000000 00000001 00000002 00000003
[18717.040531] xhci_hcd 0000:02:00.0: AER: can't recover (no error_detected callback)
[18717.040532] ahci 0000:02:00.1: AER: can't recover (no error_detected callback)
[18717.040558] r8169 0000:05:00.0: AER: can't recover (no error_detected callback)
[18717.040566] pcieport 0000:00:01.3: AER: device recovery failed
```
ras-mc-ctl --errors
```
# trimmed output as i've not figured out how to clear the reported errors yet (except rebooting)
PCIe AER events:
15 2021-02-27 07:59:52 +0100 0000:02:00.0 Corrected error: Bad TLP
16 2021-02-27 07:59:52 +0100 0000:02:00.0 Uncorrected (Non-Fatal) error: Completer Abort TLP Header: 00000000 00000001 00000002 00000003
```
nixos module used for the machine
```
{ config, lib, pkgs, ...}: {

# recreation of rasdaemon-edac, -mce and -aer tests
  hardware.rasdaemon.enable = true;
  boot.kernelPatches = [{
    name = "rasdaemon-tests";
    patch = null;
    extraConfig = ''
      EDAC_DEBUG y
      X86_MCE_INJECT y

      PCIEPORTBUS y
      PCIEAER y
      PCIEAER_INJECT y
    '';
  }];
  boot.initrd.kernelModules = [
    "edac_core"
    "amd64_edac_mod"
    "mce-inject"
    "aer-inject"
  ];
  environment.systemPackages = with pkgs; [
    rasdaemon
    error-inject.edac-inject
    error-inject.mce-inject
    error-inject.aer-inject
  ];
}
```
