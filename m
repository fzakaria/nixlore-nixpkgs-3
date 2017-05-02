From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine unbootable with ati_unfree driver
Date: Tue, 02 May 2017 20:45:34 +0000
Message-ID: <24210.c298755806@nixpkgs.nixlore.dev>
In-Reply-To: <24210@nixpkgs.nixlore.dev>
References: <24210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24210#issuecomment-298755806
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here, and seems to have remained unsolved. My (relevant) journalctl logs, for correlation:
```
May 02 19:57:48 desktop-home kernel: ------------[ cut here ]------------
May 02 19:57:48 desktop-home kernel: WARNING: CPU: 5 PID: 1016 at 
/tmp/nix-build-linux-4.9.25.drv-0/linux-4.9.25/drivers/pci/msi.c:10
May 02 19:57:48 desktop-home kernel: Modules linked in: af_packet msr nf_conntrack_ipv6 nf_defrag_ipv6 nf_conntrack_ipv4 
nf_defrag_ip
May 02 19:57:48 desktop-home kernel:  k10temp fam15h_power snd_hwdep i2c_core button mii fjes shpchp nuvoton_cir rc_core 
acpi_cpufreq
May 02 19:57:48 desktop-home kernel: CPU: 5 PID: 1016 Comm: X Tainted: P           O    4.9.25 #1-NixOS
May 02 19:57:48 desktop-home kernel: Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./970 Pro3 R2.0, BIOS P1.70 
06/05/201
May 02 19:57:48 desktop-home kernel:  ffffa1f44246f930 ffffffff9e0f4b13 0000000000000000 0000000000000000
May 02 19:57:48 desktop-home kernel:  ffffa1f44246f970 ffffffff9de6f3db 0000042fc0dbe664 0000000000001002
May 02 19:57:48 desktop-home kernel:  0000000000000001 0000000000000000 ffffa1f44246fa18 ffff8eddac191000
May 02 19:57:48 desktop-home kernel: Call Trace:
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e0f4b13>] dump_stack+0x63/0x90
May 02 19:57:48 desktop-home kernel:  [<ffffffff9de6f3db>] __warn+0xcb/0xf0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9de6f4cd>] warn_slowpath_null+0x1d/0x20
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e1574ad>] __pci_enable_msi_range+0x3bd/0x3f0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e1574f0>] pci_enable_msi_range+0x10/0x20
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0ae7428>] KCL_RequestMSI+0x18/0x30 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b0b05c>] IRQMGR_initialize+0x2bc/0x410 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b0ad47>] ? IRQMGR_alloc_context+0xb7/0x110 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b09587>] ? irqmgr_wrap_initialize+0x27/0x140 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b0ab45>] ? firegl_irqmgr_init+0x55/0x100 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b1be91>] ? hal_init_gpu+0x221/0x4e0 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0af52fe>] ? firegl_open+0x2de/0x310 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0ae3247>] ? ip_firegl_open+0x17/0x20 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0ae4ab6>] ? firegl_stub_open+0x96/0x100 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfeef30>] ? chrdev_open+0xb0/0x190
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfe76e8>] ? do_dentry_open+0x208/0x2f0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfeee80>] ? cdev_put+0x30/0x30
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfe8aac>] ? vfs_open+0x4c/0x70
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dff516b>] ? may_open+0x9b/0x100
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dff8d25>] ? path_openat+0x2d5/0x13d0
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0aed9ab>] ? drm_free+0x11b/0x1a0 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0aeb672>] ? KCL_DEBUG_Print_Trace+0x32/0xf0 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dffaf7e>] ? do_filp_open+0x7e/0xe0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e002134>] ? dput+0xc4/0x250
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfcc9b6>] ? kmem_cache_alloc+0x156/0x1b0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dff9ff6>] ? getname_flags+0x56/0x1f0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e009036>] ? __alloc_fd+0x46/0x170
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfe8e7b>] ? do_sys_open+0x11b/0x1f0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfe8f6e>] ? SyS_open+0x1e/0x20
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e362d37>] ? entry_SYSCALL_64_fastpath+0x1a/0xa9
May 02 19:57:48 desktop-home kernel: ---[ end trace 6b0792c09d200ede ]---
May 02 19:57:48 desktop-home kernel: ------------[ cut here ]------------
May 02 19:57:48 desktop-home kernel: kernel BUG at /tmp/nix-build-linux-4.9.25.drv-0/linux-4.9.25/drivers/pci/msi.c:371!
May 02 19:57:48 desktop-home kernel: invalid opcode: 0000 [#1] SMP
May 02 19:57:48 desktop-home kernel: Modules linked in: af_packet msr nf_conntrack_ipv6 nf_defrag_ipv6 nf_conntrack_ipv4 
nf_defrag_ipv4 xt_conntrack nf_conntrack fglrx(PO) ip6t_rpfilter ipt_rpfilter ip6table_raw iptable_raw xt_pkttype nf_log_ipv6 
nls_iso8859_1 nf_log_ipv
May 02 19:57:48 desktop-home kernel:  k10temp fam15h_power snd_hwdep i2c_core button mii fjes shpchp nuvoton_cir rc_core 
acpi_cpufreq tpm_tis tpm_tis_core tpm snd_pcm_oss snd_mixer_oss snd_pcm snd_timer snd soundcore arc4 ecb ppp_mppe ppp_generic 
slhc loop cpufreq_ondema
May 02 19:57:48 desktop-home kernel: CPU: 5 PID: 1016 Comm: X Tainted: P        W  O    4.9.25 #1-NixOS
May 02 19:57:48 desktop-home kernel: Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./970 Pro3 R2.0, BIOS P1.70 
06/05/2014
May 02 19:57:48 desktop-home kernel: task: ffff8edda6f8ea00 task.stack: ffffa1f44246c000
May 02 19:57:48 desktop-home kernel: RIP: 0010:[<ffffffff9e1568e8>]  [<ffffffff9e1568e8>] free_msi_irqs+0x58/0x1b0
May 02 19:57:48 desktop-home kernel: RSP: 0018:ffffa1f44246f960  EFLAGS: 00010282
May 02 19:57:48 desktop-home kernel: RAX: ffff8edda5d88e00 RBX: 0000000000000000 RCX: 0000000000000000
May 02 19:57:48 desktop-home kernel: RDX: 0000000000000000 RSI: 0000000000000020 RDI: ffff8eddadc00128
May 02 19:57:48 desktop-home kernel: RBP: ffffa1f44246f980 R08: ffff8edda5d88e00 R09: ffff8eddadc00000
May 02 19:57:48 desktop-home kernel: R10: 0000000000000000 R11: 0000000000000040 R12: ffff8eddac191298
May 02 19:57:48 desktop-home kernel: R13: ffff8eddac191000 R14: ffff8edda65e9ea0 R15: ffff8eddac191000
May 02 19:57:48 desktop-home kernel: FS:  00007ff863fd01c0(0000) GS:ffff8eddbed40000(0000) knlGS:0000000000000000
May 02 19:57:48 desktop-home kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
May 02 19:57:48 desktop-home kernel: CR2: 00007ff85fed78d0 CR3: 0000000425acc000 CR4: 00000000000406e0
May 02 19:57:48 desktop-home kernel: Stack:
May 02 19:57:48 desktop-home kernel:  0000000000000001 0000000000000001 0000000000000000 ffff8edda90700c0
May 02 19:57:48 desktop-home kernel:  ffffa1f44246f9d8 ffffffff9e157410 ffff8eddac191298 ffff8eddac1910a0
May 02 19:57:48 desktop-home kernel:  00000001ffffffe4 0080000000000001 0000000000001002 ffffa1f44246fa58
May 02 19:57:48 desktop-home kernel: Call Trace:
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e157410>] __pci_enable_msi_range+0x320/0x3f0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e1574f0>] pci_enable_msi_range+0x10/0x20
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0ae7428>] KCL_RequestMSI+0x18/0x30 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b0b05c>] IRQMGR_initialize+0x2bc/0x410 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b0ad47>] ? IRQMGR_alloc_context+0xb7/0x110 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b09587>] ? irqmgr_wrap_initialize+0x27/0x140 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b0ab45>] ? firegl_irqmgr_init+0x55/0x100 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0b1be91>] ? hal_init_gpu+0x221/0x4e0 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0af52fe>] ? firegl_open+0x2de/0x310 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0ae3247>] ? ip_firegl_open+0x17/0x20 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0ae4ab6>] ? firegl_stub_open+0x96/0x100 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfeef30>] ? chrdev_open+0xb0/0x190
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfe76e8>] ? do_dentry_open+0x208/0x2f0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfeee80>] ? cdev_put+0x30/0x30
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfe8aac>] ? vfs_open+0x4c/0x70
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dff516b>] ? may_open+0x9b/0x100
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dff8d25>] ? path_openat+0x2d5/0x13d0
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0aed9ab>] ? drm_free+0x11b/0x1a0 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffffc0aeb672>] ? KCL_DEBUG_Print_Trace+0x32/0xf0 [fglrx]
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dffaf7e>] ? do_filp_open+0x7e/0xe0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e002134>] ? dput+0xc4/0x250
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfcc9b6>] ? kmem_cache_alloc+0x156/0x1b0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dff9ff6>] ? getname_flags+0x56/0x1f0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e009036>] ? __alloc_fd+0x46/0x170
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfe8e7b>] ? do_sys_open+0x11b/0x1f0
May 02 19:57:48 desktop-home kernel:  [<ffffffff9dfe8f6e>] ? SyS_open+0x1e/0x20
May 02 19:57:48 desktop-home kernel:  [<ffffffff9e362d37>] ? entry_SYSCALL_64_fastpath+0x1a/0xa9
May 02 19:57:48 desktop-home kernel: Code: 2c 41 8b 46 14 85 c0 74 24 31 db eb 0d 83 c3 01 41 39 5e 14 76 17 41 8b 7e 10 01 
df e8 b2 90 d6 ff 48 83 b8 90 00 00 00 00 74 e2 <0f> 0b 4d 8b 36 4d 39 f4 75 c4 49 8b bd 88 02 00 00 48 85 ff 0f 
May 02 19:57:48 desktop-home kernel: RIP  [<ffffffff9e1568e8>] free_msi_irqs+0x58/0x1b0
May 02 19:57:48 desktop-home kernel:  RSP <ffffa1f44246f960>
May 02 19:57:49 desktop-home kernel: ---[ end trace 6b0792c09d200edf ]---
May 02 19:57:49 desktop-home systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
May 02 19:57:49 desktop-home systemd[1]: display-manager.service: Unit entered failed state.
May 02 19:57:49 desktop-home systemd[1]: display-manager.service: Failed with result 'exit-code'.
May 02 19:57:49 desktop-home systemd[1]: display-manager.service: Service hold-off time over, scheduling restart.
May 02 19:57:49 desktop-home systemd[1]: Stopped X11 Server.
-- Subject: Unit display-manager.service has finished shutting down
-- Defined-By: systemd
-- Support: http://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit display-manager.service has finished shutting down.
```
