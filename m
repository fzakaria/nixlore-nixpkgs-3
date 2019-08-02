From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi low-level crash
Date: Fri, 02 Aug 2019 07:47:04 +0000
Message-ID: <40091.c517596249@nixpkgs.nixlore.dev>
In-Reply-To: <40091@nixpkgs.nixlore.dev>
References: <40091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40091#issuecomment-517596249
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run into a similar (the same?) issue after updating `nixos-unstable` to 239fffc90d7 yesterday. Both of my laptops have lost wifi. I am not using NetworkManager; this issue occurs straight after booting the machine:

~~~
kernel: iwlwifi 0000:3b:00.0: Found debug destination: EXTERNAL_DRAM
kernel: iwlwifi 0000:3b:00.0: Found debug configuration: 0
kernel: iwlwifi 0000:3b:00.0: loaded firmware version 46.a41adfe7.0 op_mode iwlmvm
kernel: iwlwifi 0000:3b:00.0: Detected Intel(R) Wireless-AC 9260 160MHz, REV=0x324
kernel: iwlwifi 0000:3b:00.0: Applying debug destination EXTERNAL_DRAM
kernel: iwlwifi 0000:3b:00.0: Allocated 0x00400000 bytes for firmware monitor.
kernel: iwlwifi 0000:3b:00.0: base HW address: a4:c3:f0:b5:10:71
kernel: ieee80211 phy129: Selected rate control algorithm 'iwl-mvm-rs'
kernel: iwlwifi 0000:3b:00.0 wlp59s0: renamed from wlan0
systemd-udevd[903]: link_config: autonegotiation is unset or enabled, the speed and duplex are not writable.
systemd-udevd[903]: Process '/nix/store/sxpbkwbr78g6fpq8a9lgzs59amzswqqk-procps-3.3.15/bin/sysctl net.ipv6.conf.wlan0.use_tempaddr=2' failed with exit code 255.
kernel: iwlwifi 0000:3b:00.0: Applying debug destination EXTERNAL_DRAM
kernel: iwlwifi 0000:3b:00.0: FW already configured (0) - re-configuring
kernel: iwlwifi 0000:3b:00.0: Microcode SW error detected. Restarting 0x0.
kernel: iwlwifi 0000:3b:00.0: Start IWL Error Log Dump:
kernel: iwlwifi 0000:3b:00.0: Status: 0x00000080, count: 6
kernel: iwlwifi 0000:3b:00.0: Loaded firmware version: 46.a41adfe7.0
kernel: iwlwifi 0000:3b:00.0: 0x00000071 | NMI_INTERRUPT_UMAC_FATAL
kernel: iwlwifi 0000:3b:00.0: 0x00A022F0 | trm_hw_status0
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | trm_hw_status1
kernel: iwlwifi 0000:3b:00.0: 0x004882F2 | branchlink2
kernel: iwlwifi 0000:3b:00.0: 0x004793A2 | interruptlink1
kernel: iwlwifi 0000:3b:00.0: 0x00480EA2 | interruptlink2
kernel: iwlwifi 0000:3b:00.0: 0x0001A7D2 | data1
kernel: iwlwifi 0000:3b:00.0: 0x00001000 | data2
kernel: iwlwifi 0000:3b:00.0: 0xE0000008 | data3
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | beacon time
kernel: iwlwifi 0000:3b:00.0: 0x00040D43 | tsf low
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | tsf hi
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | time gp1
kernel: iwlwifi 0000:3b:00.0: 0x00040D43 | time gp2
kernel: iwlwifi 0000:3b:00.0: 0x00000001 | uCode revision type
kernel: iwlwifi 0000:3b:00.0: 0x0000002E | uCode version major
kernel: iwlwifi 0000:3b:00.0: 0xA41ADFE7 | uCode version minor
kernel: iwlwifi 0000:3b:00.0: 0x00000321 | hw version
kernel: iwlwifi 0000:3b:00.0: 0x18489004 | board version
kernel: iwlwifi 0000:3b:00.0: 0x00240405 | hcmd
kernel: iwlwifi 0000:3b:00.0: 0x00022000 | isr0
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | isr1
kernel: iwlwifi 0000:3b:00.0: 0x20001802 | isr2
kernel: iwlwifi 0000:3b:00.0: 0x404000C0 | isr3
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | isr4
kernel: iwlwifi 0000:3b:00.0: 0x00240405 | last cmd Id
kernel: iwlwifi 0000:3b:00.0: 0x0001A7D2 | wait_event
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | l2p_control
kernel: iwlwifi 0000:3b:00.0: 0x00000020 | l2p_duration
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | l2p_mhvalid
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | l2p_addr_match
kernel: iwlwifi 0000:3b:00.0: 0x0000000D | lmpm_pmg_sel
kernel: iwlwifi 0000:3b:00.0: 0x19062027 | timestamp
kernel: iwlwifi 0000:3b:00.0: 0x00001840 | flow_handler
kernel: iwlwifi 0000:3b:00.0: Start IWL Error Log Dump:
kernel: iwlwifi 0000:3b:00.0: Status: 0x00000080, count: 7
kernel: iwlwifi 0000:3b:00.0: 0x20000034 | NMI_INTERRUPT_WDG
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | umac branchlink1
kernel: iwlwifi 0000:3b:00.0: 0xC008887A | umac branchlink2
kernel: iwlwifi 0000:3b:00.0: 0xC0084C80 | umac interruptlink1
kernel: iwlwifi 0000:3b:00.0: 0xC0080708 | umac interruptlink2
kernel: iwlwifi 0000:3b:00.0: 0x00000400 | umac data1
kernel: iwlwifi 0000:3b:00.0: 0xC0080708 | umac data2
kernel: iwlwifi 0000:3b:00.0: 0xDEADBEEF | umac data3
kernel: iwlwifi 0000:3b:00.0: 0x0000002E | umac major
kernel: iwlwifi 0000:3b:00.0: 0xA41ADFE7 | umac minor
kernel: iwlwifi 0000:3b:00.0: 0x00040D2A | frame pointer
kernel: iwlwifi 0000:3b:00.0: 0xC0886C44 | stack pointer
kernel: iwlwifi 0000:3b:00.0: 0x00240405 | last host cmd
kernel: iwlwifi 0000:3b:00.0: 0x00004008 | isr status reg
kernel: iwlwifi 0000:3b:00.0: Fseq Registers:
kernel: iwlwifi 0000:3b:00.0: 0x743E57C8 | FSEQ_ERROR_CODE
kernel: iwlwifi 0000:3b:00.0: 0x00000000 | FSEQ_TOP_INIT_VERSION
kernel: iwlwifi 0000:3b:00.0: 0x0B89D5EB | FSEQ_CNVIO_INIT_VERSION
kernel: iwlwifi 0000:3b:00.0: 0x0000A371 | FSEQ_OTP_VERSION
kernel: iwlwifi 0000:3b:00.0: 0x384EE67D | FSEQ_TOP_CONTENT_VERSION
kernel: iwlwifi 0000:3b:00.0: 0xBF4C3FC7 | FSEQ_ALIVE_TOKEN
kernel: iwlwifi 0000:3b:00.0: 0x123E7CCF | FSEQ_CNVI_ID
kernel: iwlwifi 0000:3b:00.0: 0x098496A0 | FSEQ_CNVR_ID
kernel: iwlwifi 0000:3b:00.0: 0x01000200 | CNVI_AUX_MISC_CHIP
kernel: iwlwifi 0000:3b:00.0: 0x01300202 | CNVR_AUX_MISC_CHIP
kernel: iwlwifi 0000:3b:00.0: 0x0000485B | CNVR_SCU_SD_REGS_SD_REG_DIG_DCDC_VTRIM
kernel: iwlwifi 0000:3b:00.0: 0x0BADCAFE | CNVR_SCU_SD_REGS_SD_REG_ACTIVE_VDIG_MIRROR
kernel: iwlwifi 0000:3b:00.0: Collecting data: trigger 2 fired.
kernel: ieee80211 phy129: Hardware restart was requested
kernel: iwlwifi 0000:3b:00.0: iwlwifi transaction failed, dumping registers
kernel: iwlwifi 0000:3b:00.0: iwlwifi device config registers:
kernel: iwlwifi 0000:3b:00.0: 00000000: 25268086 00100406 02800029 00000010 ed400004 00000000 00000000 00000000
kernel: iwlwifi 0000:3b:00.0: 00000020: 00000000 00000000 00000000 40108086 00000000 000000c8 00000000 0000010b
kernel: iwlwifi 0000:3b:00.0: iwlwifi device memory mapped registers:
kernel: iwlwifi 0000:3b:00.0: 00000000: 18489004 00000040 00000000 00000000 00000000 00000000 00027e1f 00000000
kernel: iwlwifi 0000:3b:00.0: 00000020: 00000000 0c040005 00000321 d55555d5 d55555d5 d55555d5 80008040 041f0042
kernel: iwlwifi 0000:3b:00.0: iwlwifi device AER capability structure:
kernel: iwlwifi 0000:3b:00.0: 00000000: 14c10001 00000000 00000000 00462031 00000000 00002000 00000000 00000000
kernel: iwlwifi 0000:3b:00.0: 00000020: 00000000 00000000 00000000
kernel: iwlwifi 0000:3b:00.0: iwlwifi parent port (0000:00:1c.0) config registers:
kernel: iwlwifi 0000:00:1c.0: 00000000: a3388086 00100407 060400f0 00810010 00000000 00000000 003b3b00 200000f0
kernel: iwlwifi 0000:00:1c.0: 00000020: ed40ed40 0001fff1 00000000 00000000 00000000 00000040 00000000 0012010b
kernel: iwlwifi 0000:3b:00.0: iwlwifi root port (0000:00:1c.0) AER cap structure:
kernel: iwlwifi 0000:00:1c.0: 00000000: 14010001 00000000 00010000 00060011 00000000 00002000 00000000 00000000
kernel: iwlwifi 0000:00:1c.0: 00000020: 00000000 00000000 00000000 00000000 00000000 00000000
kernel: iwlwifi 0000:3b:00.0: FW error in SYNC CMD GEO_TX_POWER_LIMIT
kernel: CPU: 7 PID: 3155 Comm: dhcpcd Tainted: G           O      5.2.4 #1-NixOS
kernel: Hardware name: Dell Inc. Precision 5530/0NFGCT, BIOS 1.8.1 02/01/2019
kernel: Call Trace:
kernel:  dump_stack+0x5c/0x7b
kernel:  iwl_trans_pcie_send_hcmd+0x4cd/0x510 [iwlwifi]
kernel:  ? wait_woken+0x80/0x80
kernel:  iwl_trans_send_cmd+0x6a/0xf0 [iwlwifi]
kernel:  iwl_mvm_send_cmd+0x23/0x80 [iwlmvm]
kernel:  iwl_mvm_send_cmd_pdu+0x58/0x80 [iwlmvm]
kernel:  ? iwl_mvm_up+0x949/0x9b0 [iwlmvm]
kernel:  iwl_mvm_up+0x949/0x9b0 [iwlmvm]
kernel:  __iwl_mvm_mac_start+0x1d7/0x2e0 [iwlmvm]
kernel:  iwl_mvm_mac_start+0x46/0x100 [iwlmvm]
kernel:  drv_start+0x43/0x100 [mac80211]
kernel:  ieee80211_do_open+0x1ea/0x870 [mac80211]
kernel:  ? ieee80211_check_concurrent_iface+0x166/0x1d0 [mac80211]
kernel:  __dev_open+0xd8/0x170
kernel:  __dev_change_flags+0x17d/0x1d0
kernel:  dev_change_flags+0x23/0x60
kernel:  devinet_ioctl+0x5b8/0x710
kernel:  inet_ioctl+0x1af/0x200
kernel:  ? dev_get_by_name_rcu+0x69/0x80
kernel:  ? sock_do_ioctl+0x4d/0x150
kernel:  ? inet_stream_connect+0x50/0x50
kernel:  sock_do_ioctl+0x4d/0x150
kernel:  ? sock_ioctl+0x34f/0x3c0
kernel:  sock_ioctl+0x34f/0x3c0
kernel:  ? do_vfs_ioctl+0xa4/0x630
kernel:  ? dlci_ioctl_set+0x30/0x30
kernel:  do_vfs_ioctl+0xa4/0x630
kernel:  ksys_ioctl+0x70/0x80
kernel:  __x64_sys_ioctl+0x16/0x20
kernel:  do_syscall_64+0x4e/0x130
kernel:  entry_SYSCALL_64_after_hwframe+0x44/0xa9
kernel: RIP: 0033:0x7f93457adb57
kernel: Code: 00 00 00 48 8b 05 29 53 0c 00 64 c7 00 26 00 00 00 48 c7 c0 ff ff ff ff c3 66 2e 0f 1f 84 00 00 00 00 00 b8 10 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d f9 52 0c 00 f7 d8 64 89 01 48
kernel: RSP: 002b:00007ffc0a13eee8 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
kernel: RAX: ffffffffffffffda RBX: 0000000000bfa070 RCX: 00007f93457adb57
kernel: RDX: 00007ffc0a13eef0 RSI: 0000000000008914 RDI: 0000000000000009
kernel: RBP: 0000000000001043 R08: 00007ffc0a13eeff R09: 1999999999999999
kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000001002
kernel: R13: 0000000000000000 R14: 00007ffc0a13eef0 R15: 0000000000bfa070
kernel: iwlwifi 0000:3b:00.0: Firmware not running - cannot dump error
kernel: pci_raw_set_power_state: 8 callbacks suppressed
kernel: pci 0000:01:00.0: Refused to change power state, currently in D3
kernel: pci 0000:01:00.0: Refused to change power state, currently in D3
~~~~
