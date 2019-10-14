From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Don't use deprecated dbusdirs
Date: Mon, 14 Oct 2019 14:27:36 +0000
Message-ID: <68875.c541711348@nixpkgs.nixlore.dev>
In-Reply-To: <68875@nixpkgs.nixlore.dev>
References: <68875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68875#issuecomment-541711348
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this broke WPA Supplicant (at least I can't find anything else that would have caused this):

```
Oct 14 09:22:02 nixus dbus-daemon[1819]: dbus[1819]: Failed to start message bus: Failed to read directory "/nix/store/4n7bwq053a3gfz7w8dyigizvq3iydj0h-wpa_supplicant-2.9/share/dbus-1/system.d": Not a directory
Oct 14 09:22:02 nixus systemd[1769]: systemd-logind.service: Executable /sbin/modprobe missing, skipping: No such file or directory
Oct 14 09:22:03 nixus kernel: iwlwifi 0000:01:00.0: Applying debug destination EXTERNAL_DRAM
Oct 14 09:22:03 nixus kernel: iwlwifi 0000:01:00.0: Applying debug destination EXTERNAL_DRAM
Oct 14 09:22:03 nixus kernel: iwlwifi 0000:01:00.0: FW already configured (0) - re-configuring
Oct 14 09:22:03 nixus kernel: IPv6: ADDRCONF(NETDEV_UP): wlp1s0: link is not ready
Oct 14 09:22:03 nixus dhcpcd[1761]: wlp1s0: waiting for carrier
Oct 14 09:22:03 nixus dhcpcd[1761]: wlp1s0: carrier acquired
Oct 14 09:22:03 nixus dhcpcd[1761]: DUID 00:04:d7:9c:d0:a5:72:1f:c7:40:bd:7d:89:00:f7:a2:77:3c
Oct 14 09:22:03 nixus dhcpcd[1761]: wlp1s0: IAID 88:6f:25:20
Oct 14 09:22:03 nixus dhcpcd[1761]: wlp1s0: adding address fe80::4e34:88ff:fe6f:2520
Oct 14 09:22:03 nixus dhcpcd[1761]: wlp1s0: carrier lost
Oct 14 09:22:03 nixus dhcpcd[1761]: wlp1s0: deleting address fe80::4e34:88ff:fe6f:2520
Oct 14 09:22:33 nixus dhcpcd[1761]: timed out
Oct 14 09:22:33 nixus dhcpcd[1761]: timed out
Oct 14 09:22:33 nixus dhcpcd[1761]: forked to background, child pid 1950
```
