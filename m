From: "MoritzFago" <MoritzFago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using nested virtualisation hangs the VM
Date: Thu, 02 Jan 2020 20:43:33 +0000
Message-ID: <76839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76839
X-GitHub-Login: MoritzFago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using Freebsd 12.0-RELEASE-p12 and bhyve hangs the VM with a Null Pointer dereference in the hosts kernel.

**To Reproduce**
Steps to reproduce the behavior:
1. Install FreeBSD inside a libvirt-VM
2. `sudo sh /usr/share/examples/bhyve/vmrun.sh -c 1 -m 1024M  -i -I FreeBSD-12.1-RELEASE-amd64-mini-memstick.img freebsd`

**Expected behavior**
No hang

**Additional context**
from dmesg
```
[7129736.891924] BUG: unable to handle kernel NULL pointer dereference at 0000000000000000
[7129736.893873] PGD 0 P4D 0
[7129736.895757] Oops: 0002 [#4] SMP PTI
[7129736.897606] CPU: 5 PID: 24405 Comm: CPU 1/KVM Tainted: G      D   I       4.19.78 #1-NixOS
[7129736.899444] Hardware name: Dell Inc. PowerEdge T610/09CGW2, BIOS 6.4.0 07/23/2013
[7129736.901300] RIP: 0010:kvm_write_guest_virt_system+0x15/0x40 [kvm]
[7129736.903105] Code: 00 00 00 00 41 c1 e0 02 5b 5d 41 5c 41 5d 41 5e e9 50 ee ff ff 66 66 66 66 90 c6 87 39 56 00 00 01 48 89 f0 4d 89 c1 48 89 d6 <49> c7 00 00 00 00 00 89 ca 48 89 f9 48 89 c7 49 c7 40 08 00 00 00
[7129736.906751] RSP: 0018:ffffad60871bbce0 EFLAGS: 00010202
[7129736.908536] RAX: fffffe002baef668 RBX: ffff978859f00000 RCX: 0000000000000008
[7129736.910312] RDX: ffffad60871bbcf0 RSI: ffffad60871bbcf0 RDI: ffff978859f00000
[7129736.912059] RBP: 0000000037c18178 R08: 0000000000000000 R09: 0000000000000000
[7129736.913775] R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000000
[7129736.915459] R13: 0000000000000002 R14: ffff97895952230c R15: 0000000000000000
[7129736.917116] FS:  00007fde37fff700(0000) GS:ffff978367b00000(0000) knlGS:0000000000000000
[7129736.918764] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[7129736.920389] CR2: 0000000000000000 CR3: 0000000c5fbec000 CR4: 00000000000026e0
[7129736.921994] Call Trace:
[7129736.923576]  handle_vmread+0x27d/0x2f0 [kvm_intel]
[7129736.925136]  ? vmx_vcpu_run+0x5d4/0xc30 [kvm_intel]
[7129736.926691]  kvm_arch_vcpu_ioctl_run+0x6fc/0x19e0 [kvm]
[7129736.928200]  ? seccomp_run_filters+0x5c/0xb0
[7129736.929690]  kvm_vcpu_ioctl+0x2b8/0x5e0 [kvm]
[7129736.931141]  ? __seccomp_filter+0x44/0x4a0
[7129736.932581]  ? kvm_suspend+0x20/0x20 [kvm]
[7129736.933984]  do_vfs_ioctl+0xa4/0x620
[7129736.935361]  ? syscall_trace_enter+0x192/0x2b0
[7129736.936703]  ksys_ioctl+0x60/0x90
[7129736.938012]  __x64_sys_ioctl+0x16/0x20
[7129736.939288]  do_syscall_64+0x4e/0x100
[7129736.940536]  entry_SYSCALL_64_after_hwframe+0x44/0xa9
[7129736.941760] RIP: 0033:0x7fde4778eb57
[7129736.942956] Code: 00 00 00 48 8b 05 29 53 0c 00 64 c7 00 26 00 00 00 48 c7 c0 ff ff ff ff c3 66 2e 0f 1f 84 00 00 00 00 00 b8 10 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d f9 52 0c 00 f7 d8 64 89 01 48
[7129736.945374] RSP: 002b:00007fde37ffe508 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
[7129736.946564] RAX: ffffffffffffffda RBX: 000000000000ae80 RCX: 00007fde4778eb57
[7129736.947730] RDX: 0000000000000000 RSI: 000000000000ae80 RDI: 000000000000001b
[7129736.948875] RBP: 0000000000000000 R08: 0000559685b28b90 R09: 000000003b9aca00
[7129736.950002] R10: 0000000000000001 R11: 0000000000000246 R12: 00005596872ca070
[7129736.951110] R13: 0000559685b05080 R14: 00007fde4402a000 R15: 0000000000000000
[7129736.952178] Modules linked in: vhost_net vhost tap devlink xt_CHECKSUM ipt_MASQUERADE ipt_REJECT nf_reject_ipv4 ip6table_mangle ip6table_nat nf_nat_ipv6 iptable_mangle nf_tables nfnetlink bridge stp llc 8021q mgag200 nls_iso8859_1 nls_cp437 vfat fat ttm ipmi_ssif drm_kms_helper drm ipmi_si agpgart ipmi_devintf i2c_algo_bit fb_sys_fops syscopyarea sysfillrect sysimgblt intel_powerclamp i2c_core ipmi_msghandler iTCO_wdt deflate gpio_ich coretemp intel_cstate uas intel_uncore dcdbas efi_pstore button evdev joydev input_leds pstore mousedev led_class efivars mac_hid hed i7core_edac ata_generic pata_acpi edac_core ioatdma bnx2 lpc_ich wmi acpi_power_meter pcc_cpufreq dca iptable_nat nf_nat_ipv4 nf_nat xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 libcrc32c ip6t_rpfilter ipt_rpfilter ip6table_raw
[7129736.959775]  iptable_raw xt_pkttype nf_log_ipv6 nf_log_ipv4 nf_log_common xt_LOG xt_tcpudp ip6table_filter ip6_tables iptable_filter sch_fq_codel atkbd libps2 serio loop tun kvm_intel kvm irqbypass efivarfs ip_tables x_tables ipv6 crc_ccitt autofs4 ext4 crc32c_generic crc16 mbcache jbd2 fscrypto hid_generic usbhid hid usb_storage sr_mod cdrom sd_mod ata_piix libata crc32c_intel uhci_hcd ehci_pci ehci_hcd megaraid_sas usbcore scsi_mod usb_common rtc_cmos dm_mod
[7129736.964256] CR2: 0000000000000000
[7129736.965444] ---[ end trace 723e5d66d0724a98 ]---
[7129736.985038] RIP: 0010:kvm_write_guest_virt_system+0x15/0x40 [kvm]
[7129736.986221] Code: 00 00 00 00 41 c1 e0 02 5b 5d 41 5c 41 5d 41 5e e9 50 ee ff ff 66 66 66 66 90 c6 87 39 56 00 00 01 48 89 f0 4d 89 c1 48 89 d6 <49> c7 00 00 00 00 00 89 ca 48 89 f9 48 89 c7 49 c7 40 08 00 00 00
[7129736.988506] RSP: 0018:ffffad608758bce0 EFLAGS: 00010202
[7129736.989638] RAX: fffffe0029180668 RBX: ffff9788936a8000 RCX: 0000000000000008
[7129736.990793] RDX: ffffad608758bcf0 RSI: ffffad608758bcf0 RDI: ffff9788936a8000
[7129736.991925] RBP: 0000000037c18178 R08: 0000000000000000 R09: 0000000000000000
[7129736.993072] R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000000
[7129736.994221] R13: 0000000000000002 R14: ffff9787e3e9230c R15: 0000000000000000
[7129736.995371] FS:  00007fde37fff700(0000) GS:ffff978367b00000(0000) knlGS:0000000000000000
[7129736.996517] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[7129736.997674] CR2: 0000000000000000 CR3: 0000000c5fbec000 CR4: 00000000000026e0
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.09.741.dbad7c7d59f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.741.dbad7c7d59f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76839
