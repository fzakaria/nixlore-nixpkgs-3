From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Tue, 24 Sep 2019 22:28:47 +0000
Message-ID: <68147.c534773335@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-534773335
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We currently default to `internal`. Also, I'm not sure if the problem would be them conflicting in any way. iwd has nothing to do with dhcp.

Actually, I think `dhclient` is the default if I read the code on [master](https://github.com/NixOS/nixpkgs/blob/6d2e24e80e8a0cc5318bc93d5c6b565008aea245/nixos/modules/services/networking/networkmanager.nix#L202) correctly.
Also from the [Arch Wiki](https://wiki.archlinux.org/index.php/Iwd):
```Since version 0.19, iwd can assign IP address(es) and set up routes using a built-in DHCP client or with static configuration.```
Although according to https://git.kernel.org/pub/scm/network/wireless/iwd.git/commit/?id=199e647ffde38584d5bab609de38bea973082ffe iwd's internal dhcp should be off by default.
