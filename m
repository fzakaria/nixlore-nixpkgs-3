From: "snajpa" <snajpa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Tue, 23 Jun 2020 11:25:01 +0000
Message-ID: <59914.c648084442@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-648084442
X-GitHub-Login: snajpa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting this too with linux `5.8-rc2`:

```
GOT: Defined at drivers/net/wireless/realtek/rtw88/Kconfig:28
GOT:   Prompt: Realtek 8822BE PCI wireless network adapter
GOT:   Depends on: NETDEVICES [=y] && WLAN [=y] && WLAN_VENDOR_REALTEK [=y] && RTW88 [=m] && PCI [=y]
GOT:   Location:
GOT:     -> Device Drivers
GOT:       -> Network device support (NETDEVICES [=y])
GOT:         -> Wireless LAN (WLAN [=y])
GOT:           -> Realtek devices (WLAN_VENDOR_REALTEK [=y])
GOT:             -> Realtek 802.11ac wireless chips support (RTW88 [=m])
GOT: Selects: RTW88_CORE [=n] && RTW88_PCI [=n] && RTW88_8822B [=n]
GOT:
GOT:
GOT:
QUESTION:         Realtek 8822BE PCI wireless network adapter, NAME: RTW88_8822BE, ALTS: N/m/?, ANSWER: y
repeated question:         Realtek 8822BE PCI wireless network adapter at /nix/store/ri66gafl5xrrqkf5jssjpj10xd1jad3n-generate-config.pl line 81.

Error in reading or end of file.

Error in reading or end of file.

Error in reading or end of file.
```
