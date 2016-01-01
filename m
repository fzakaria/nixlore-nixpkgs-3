From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanager tries to execute /sbin/modprobe
Date: Fri, 01 Jan 2016 14:09:08 +0000
Message-ID: <12063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12063
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use network-manager to create a wifi-hotspot.

`journalctl --unit network-manager` gives the following:

> Jan 01 11:38:38 nixos NetworkManager[15086]: <error> [1451648318.618482] [NetworkManagerUtils.c:346] nm_utils_modprobe(): modprobe: '/sbin/modprobe ip_tables' failed: Failed to execute child process "/sbin/modprobe" (No such file or directory)

And the same for `/sbin/modprobe ip_tables`, `/sbin/modprobe iptable_nat`, `/sbin/modprobe nf_nat_ftp`, `/sbin/modprobe nf_nat_irc`, `/sbin/modprobe nf_nat_sip`, `/sbin/modprobe nf_nat_tftp`, `/sbin/modprobe nf_nat_pptp`.

The errors were followed by following with

> Jan 01 11:38:39 nixos NetworkManager[15086]: <error> [1451648319.864292] [rdisc/nm-lndp-rdisc.c:68] send_rs(): (wlp2s0): cannot send router solicitation: -101.

The workaround `ln -s /run/current-system/sw/bin/modprobe /sbin/` worked for me for now; I'll try to look into it a little bit more in the next days.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12063
