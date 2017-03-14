From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating GRUB menu [?] takes far longer on 17.09ish (on EC2) than I remember
Date: Tue, 14 Mar 2017 01:34:17 +0000
Message-ID: <23878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23878
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my log:
```
Mar 13 19:00:42 hostname amazon-init-start[848]: updating GRUB 2 menu...
Mar 13 19:03:19 hostname kernel: INFO: task /nix/store/5lfw:3866 blocked for more than 120 seconds.
Mar 13 19:03:19 hostname kernel:       Not tainted 4.9.13 #1-NixOS
Mar 13 19:03:19 hostname kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Mar 13 19:03:19 hostname kernel: /nix/store/5lfw D    0  3866   3859 0x00000000
Mar 13 19:03:19 hostname kernel:  ffff8ee67c028800 0000000000000000 ffff8ee67d2827c0 ffff8ee67f2d7dc0
Mar 13 19:03:19 hostname kernel:  ffff8ee67b9dcf80 ffff9af4c592be00 ffffffffa65593ad ffff8ee67bd404a0
Mar 13 19:03:19 hostname kernel:  0000000000000000 0000000000000000 ffff8ee67b9dcf80 ffff8ee67bd404d0
Mar 13 19:03:19 hostname kernel: Call Trace:
Mar 13 19:03:19 hostname kernel:  [<ffffffffa65593ad>] ? __schedule+0x18d/0x640
Mar 13 19:03:19 hostname kernel:  [<ffffffffa6559896>] schedule+0x36/0x80
Mar 13 19:03:19 hostname kernel:  [<ffffffffa6215726>] wb_wait_for_completion+0x46/0x80
Mar 13 19:03:19 hostname kernel:  [<ffffffffa60ad510>] ? wake_atomic_t_function+0x60/0x60
Mar 13 19:03:19 hostname kernel:  [<ffffffffa621729d>] __writeback_inodes_sb_nr+0x8d/0xc0
Mar 13 19:03:19 hostname kernel:  [<ffffffffa6217317>] writeback_inodes_sb+0x27/0x30
Mar 13 19:03:19 hostname kernel:  [<ffffffffa621d6de>] sync_filesystem+0x2e/0xa0
Mar 13 19:03:19 hostname kernel:  [<ffffffffa621d87e>] SyS_syncfs+0x3e/0x70
Mar 13 19:03:19 hostname kernel:  [<ffffffffa655e237>] entry_SYSCALL_64_fastpath+0x1a/0xa9
Mar 13 19:03:54 hostname nixos[3859]: switching to system configuration /nix/store/vvhk4azyl7dqslhz54bvpzazcl3357j6-nixos-system-unnamed-17.09pre-git
Mar 13 19:03:54 hostname amazon-init-start[848]: stopping the following units: firewall.service
Mar 13 19:03:54 hostname systemd[1]: Stopping Firewall...
Mar 13 19:03:54 hostname systemd[1]: Stopped target Local File Systems.
Mar 13 19:03:54 hostname systemd[1]: Stopped target All Network Interfaces (deprecated).
Mar 13 19:03:54 hostname systemd[1]: Stopped target Remote File Systems.
Mar 13 19:03:54 hostname systemd[1]: Stopped Firewall.
Mar 13 19:03:54 hostname amazon-init-start[848]: activating the configuration...
Mar 13 19:03:54 hostname amazon-init-start[848]: setting up /etc...
```
I'm running this at bootup on an EC2 instance but I'm not sure if any of the causes are specific to AWS. Note that the last message I see is about updating the GRUB 2 menu, and then I get a resource starvation warning, and then it finally wakes up almost 3 minutes later and resumes doing its normal stuff.

This seems to be fairly consistent now, which is worrying. I'm not 100% this is actually caused by the GRUB updater, but something is slowing it down significantly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23878
