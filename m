From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] start dhcpcd after network-interfaces
Date: Sun, 31 Aug 2014 16:54:20 +0000
Message-ID: <3899.c53993869@nixpkgs.nixlore.dev>
In-Reply-To: <3899@nixpkgs.nixlore.dev>
References: <3899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3899#issuecomment-53993869
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just the dhcpcd log lines before I restarted dhcpcd and it succeeded again (this is mostly filtered on dhcpcd, but I added some "kernel" lines just before the "removing interface" part):

```
Aug 31 14:19:53 euphemus dhcpcd[2065]: version 6.4.2 starting
Aug 31 14:19:53 euphemus dhcpcd[2065]: dev: loaded udev
Aug 31 14:19:53 euphemus dhcpcd[2065]: wired0: adding address fe80::d63d:7eff:feb8:94c3
Aug 31 14:19:54 euphemus dhcpcd[2065]: no interfaces have a carrier
Aug 31 14:19:54 euphemus dhcpcd[2065]: forked to background, child pid 2218
Aug 31 14:19:54 euphemus dhcpcd[2218]: wired0: waiting for carrier
Aug 31 14:19:54 euphemus dhcpcd[2218]: wifi0: adding address fe80::20c:f6ff:fee6:959b
Aug 31 14:19:54 euphemus dhcpcd[2218]: wifi0: waiting for carrier
Aug 31 14:19:54 euphemus dhcpcd[2218]: wifi0: waiting for carrier
Aug 31 14:19:54 euphemus kernel: r8169 0000:03:00.0 wired0: link down
Aug 31 14:19:54 euphemus kernel: IPv6: ADDRCONF(NETDEV_UP): wired0: link is not ready
Aug 31 14:19:54 euphemus kernel: NET: Registered protocol family 17
Aug 31 14:19:54 euphemus dhcpcd[2218]: wifi0: removing interface
Aug 31 14:21:06 euphemus dhcpcd[2218]: received signal TERM from PID 1, stopping
```

The TERM is wfrom when I used systemctl restart dhcpcd.

For comparison the same in the latest boot:

```
Aug 31 14:33:25 euphemus dhcpcd[2196]: version 6.4.2 starting
Aug 31 14:33:25 euphemus dhcpcd[2196]: dev: loaded udev
Aug 31 14:33:25 euphemus dhcpcd[2196]: wired0: adding address fe80::d63d:7eff:feb8:94c3
Aug 31 14:33:25 euphemus dhcpcd[2196]: wifi0: adding address fe80::20c:f6ff:fee6:959b
Aug 31 14:33:25 euphemus dhcpcd[2196]: no interfaces have a carrier
Aug 31 14:33:25 euphemus dhcpcd[2196]: forked to background, child pid 2265
Aug 31 14:33:25 euphemus dhcpcd[2265]: wired0: waiting for carrier
Aug 31 14:33:25 euphemus dhcpcd[2265]: wifi0: waiting for carrier
Aug 31 14:33:30 euphemus dhcpcd[2265]: wifi0: carrier acquired
Aug 31 14:33:30 euphemus dhcpcd[2265]: DUID 00:01:00:01:1a:81:0d:6d:00:0c:f6:e6:95:9b
Aug 31 14:33:30 euphemus dhcpcd[2265]: wifi0: IAID f6:e6:95:9b
Aug 31 14:33:30 euphemus dhcpcd[2265]: wifi0: soliciting an IPv6 router
Aug 31 14:33:30 euphemus dhcpcd[2265]: wifi0: rebinding lease of 192.168.1.57
Aug 31 14:33:35 euphemus dhcpcd[2265]: wifi0: leased 192.168.1.57 for 86400 seconds
Aug 31 14:33:35 euphemus dhcpcd[2265]: wifi0: adding route to 192.168.1.0/24
Aug 31 14:33:35 euphemus dhcpcd[2265]: wifi0: adding default route via 192.168.1.1
Aug 31 14:33:43 euphemus dhcpcd[2265]: wifi0: no IPv6 Routers available
```
