From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] nixos/networkmanager: fix merging options
Date: Thu, 07 Nov 2019 00:53:11 +0000
Message-ID: <72951.r312970676@nixpkgs.nixlore.dev>
In-Reply-To: <72951@nixpkgs.nixlore.dev>
References: <72951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72951#pullrequestreview-312970676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested building the configuration from the gnome3 test doing
```
systemctl status dhcpcd.service
```

Before this change the output I got was:
```
Nov 07 00:51:12 nixos dhcpcd[559]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
Nov 07 00:51:12 nixos dhcpcd[559]: forked to background, child pid 848
Nov 07 00:51:12 nixos systemd[1]: Started DHCP Client.
Nov 07 00:51:12 nixos dhcpcd[848]: eth0: Router Advertisement from fe80::2
Nov 07 00:51:12 nixos dhcpcd[848]: eth0: adding address fec0::1bde:24f5:4889:63d3/64
Nov 07 00:51:12 nixos dhcpcd[848]: eth0: adding route to fec0::/64
Nov 07 00:51:12 nixos dhcpcd[848]: eth0: adding default route via fe80::2
Nov 07 00:51:12 nixos dhcpcd[848]: eth0: pid 0 deleted address fec0::1bde:24f5:4889:63d3/64
Nov 07 00:51:12 nixos dhcpcd[848]: eth0: deleting default route via fe80::2
Nov 07 00:51:12 nixos dhcpcd[848]: eth0: adding default route via fe80::2
```

And the unit was active.

With this change it does not exist :+1:

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
