From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ip rule` not working on ARM64, `sslh.transparent` broken
Date: Fri, 14 Jun 2019 13:24:23 +0000
Message-ID: <61602.c502107907@nixpkgs.nixlore.dev>
In-Reply-To: <61602@nixpkgs.nixlore.dev>
References: <61602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61602#issuecomment-502107907
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthias-t thanks, that should explain it :)

From `net/ipv4/Kconfig` (forgot to paste that here):
```
config IP_MULTIPLE_TABLES
	bool "IP: policy routing"
	depends on IP_ADVANCED_ROUTER
	select FIB_RULES
	---help---
	  Normally, a router decides what to do with a received packet based
	  solely on the packet's final destination address. If you say Y here,
	  the Linux router will also be able to take the packet's source
	  address into account. Furthermore, the TOS (Type-Of-Service) field
	  of the packet can be used for routing decisions as well.

	  If you need more information, see the Linux Advanced
	  Routing and Traffic Control documentation at
	  <http://lartc.org/howto/lartc.rpdb.html>

	  If unsure, say N.
```
It should work if we add `IP_MULTIPLE_TABLES y` [here](https://github.com/NixOS/nixpkgs/blob/ec7643047c2ea1595a18ce6436ff6bebf057ac10/lib/systems/platforms.nix#L322) (AFAIK). But I'm not sure what other distributions do and why this isn't in the defconfig (from v5.1):
```
arch/arm/configs/ebsa110_defconfig:CONFIG_IP_MULTIPLE_TABLES=y
arch/arm/configs/ezx_defconfig:CONFIG_IPV6_MULTIPLE_TABLES=y
arch/arm/configs/imote2_defconfig:CONFIG_IPV6_MULTIPLE_TABLES=y
arch/arm/configs/ixp4xx_defconfig:CONFIG_IP_MULTIPLE_TABLES=y
arch/arm/configs/keystone_defconfig:CONFIG_IP_MULTIPLE_TABLES=y
arch/arm/configs/keystone_defconfig:CONFIG_IPV6_MULTIPLE_TABLES=y
arch/arm/configs/mini2440_defconfig:CONFIG_IP_MULTIPLE_TABLES=y
arch/arm/configs/multi_v7_defconfig:CONFIG_IPV6_MULTIPLE_TABLES=y
arch/arm/configs/oxnas_v6_defconfig:CONFIG_IPV6_MULTIPLE_TABLES=y
arch/arm/configs/qcom_defconfig:CONFIG_IP_MULTIPLE_TABLES=y
arch/arm/configs/tegra_defconfig:CONFIG_IPV6_MULTIPLE_TABLES=y
```
cc @dezgeg and @Ericson2314 (based on lib/systems/platforms.nix): Maybe you can help here?
