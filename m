From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Machine unbootable with ati_unfree driver
Date: Wed, 22 Mar 2017 15:42:28 +0000
Message-ID: <24210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24210
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With this driver, the machine is unbootable due to a kernel panic:
```
Mar 22 15:35:31 nixos-desktop kernel: kernel BUG at /tmp/nix-build-linux-4.9.16.drv-0/linux-4.9.16/drivers/pci/msi.c:371!
Mar 22 15:35:31 nixos-desktop kernel: invalid opcode: 0000 [#1] SMP
Mar 22 15:35:31 nixos-desktop kernel: Modules linked in: cfg80211 msr fglrx(PO) amdkfd amd_iommu_v2 amdgpu i915 snd_usb_audio snd_usbmidi_lib snd_rawmidi usb_serial_simple eeepc_wmi x86_pkg_temp_thermal usbserial asus_wmi intel_powerclamp 
Mar 22 15:35:31 nixos-desktop kernel:  battery snd shpchp edac_core tpm_tis soundcore tpm_tis_core video tpm wmi button fan loop cpufreq_ondemand vboxnetflt(O) vboxnetadp(O) vboxdrv(O) kvm_intel kvm irqbypass ip_tables x_tables ipv6 crc_cc
Mar 22 15:35:31 nixos-desktop kernel: CPU: 4 PID: 848 Comm: X Tainted: P        W  O    4.9.16 #1-NixOS
Mar 22 15:35:31 nixos-desktop kernel: Hardware name: System manufacturer System Product Name/P8Z77-V LX, BIOS 0801 07/17/2012
Mar 22 15:35:31 nixos-desktop kernel: task: ffff997c5bc7a7c0 task.stack: ffffaf81023d8000
Mar 22 15:35:31 nixos-desktop kernel: RIP: 0010:[<ffffffffbe5560f8>]  [<ffffffffbe5560f8>] free_msi_irqs+0x58/0x1b0
Mar 22 15:35:31 nixos-desktop kernel: RSP: 0018:ffffaf81023db960  EFLAGS: 00010286
Mar 22 15:35:31 nixos-desktop kernel: RAX: ffff997c54c84400 RBX: 0000000000000000 RCX: 0000000000000000
Mar 22 15:35:31 nixos-desktop kernel: RDX: 0000000000000000 RSI: 0000000000000020 RDI: ffff997c5f000128
Mar 22 15:35:31 nixos-desktop kernel: RBP: ffffaf81023db980 R08: ffff997c54c84400 R09: ffff997c5f000000
Mar 22 15:35:31 nixos-desktop kernel: R10: 0000000000000000 R11: 0000000000000040 R12: ffff997c5d736298
Mar 22 15:35:31 nixos-desktop kernel: R13: ffff997c5d736000 R14: ffff997c55c73960 R15: ffff997c5d736000
Mar 22 15:35:31 nixos-desktop kernel: FS:  00007fd03689f1c0(0000) GS:ffff997c6fb00000(0000) knlGS:0000000000000000
Mar 22 15:35:31 nixos-desktop kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Mar 22 15:35:31 nixos-desktop kernel: CR2: 00007fd0327fd8d0 CR3: 000000041b678000 CR4: 00000000001406e0
Mar 22 15:35:31 nixos-desktop kernel: Stack:
Mar 22 15:35:31 nixos-desktop kernel:  0000000000000001 0000000000000001 0000000000000000 ffff997c52e96b40
Mar 22 15:35:31 nixos-desktop kernel:  ffffaf81023db9d8 ffffffffbe556c20 ffff997c5d736298 ffff997c5d7360a0
Mar 22 15:35:31 nixos-desktop kernel:  00000001ffffffe4 0080000000000001 0000000000001002 ffffaf81023dba58
Mar 22 15:35:31 nixos-desktop kernel: Call Trace:
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe556c20>] __pci_enable_msi_range+0x320/0x3f0
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe556d00>] pci_enable_msi_range+0x10/0x20
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c59428>] KCL_RequestMSI+0x18/0x30 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c7d05c>] IRQMGR_initialize+0x2bc/0x410 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c7cd47>] ? IRQMGR_alloc_context+0xb7/0x110 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c7b587>] ? irqmgr_wrap_initialize+0x27/0x140 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c7cb45>] ? firegl_irqmgr_init+0x55/0x100 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c8de91>] ? hal_init_gpu+0x221/0x4e0 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c672fe>] ? firegl_open+0x2de/0x310 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c55247>] ? ip_firegl_open+0x17/0x20 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c56ab6>] ? firegl_stub_open+0x96/0x100 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3eebf0>] ? chrdev_open+0xb0/0x190
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3e73a8>] ? do_dentry_open+0x208/0x2f0
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3eeb40>] ? cdev_put+0x30/0x30
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3e876c>] ? vfs_open+0x4c/0x70
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3f4e2b>] ? may_open+0x9b/0x100
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3f89e5>] ? path_openat+0x2d5/0x13d0
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c5f9ab>] ? drm_free+0x11b/0x1a0 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffc0c5d672>] ? KCL_DEBUG_Print_Trace+0x32/0xf0 [fglrx]
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3fac3e>] ? do_filp_open+0x7e/0xe0
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe401df4>] ? dput+0xc4/0x250
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3cc666>] ? kmem_cache_alloc+0x156/0x1b0
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3f9cb6>] ? getname_flags+0x56/0x1f0
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe408cf6>] ? __alloc_fd+0x46/0x170
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3e8b3b>] ? do_sys_open+0x11b/0x1f0
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe3e8c2e>] ? SyS_open+0x1e/0x20
Mar 22 15:35:31 nixos-desktop kernel:  [<ffffffffbe75eaf7>] ? entry_SYSCALL_64_fastpath+0x1a/0xa9
Mar 22 15:35:31 nixos-desktop kernel: Code: 2c 41 8b 46 14 85 c0 74 24 31 db eb 0d 83 c3 01 41 39 5e 14 76 17 41 8b 7e 10 01 df e8 42 98 d6 ff 48 83 b8 90 00 00 00 00 74 e2 <0f> 0b 4d 8b 36 4d 39 f4 75 c4 49 8b bd 88 02 00 00 48 85 ff 0f 
Mar 22 15:35:31 nixos-desktop kernel: RIP  [<ffffffffbe5560f8>] free_msi_irqs+0x58/0x1b0
Mar 22 15:35:31 nixos-desktop kernel:  RSP <ffffaf81023db960>
```
### Steps to reproduce

Set `services.xserver.videoDrivers = [ "ati_unfree" ];`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24210
