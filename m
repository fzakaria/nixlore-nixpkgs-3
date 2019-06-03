From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Enable IPv6 support for IPVS (CONFIG_IP_VS_IPV6 y)
Date: Mon, 03 Jun 2019 18:07:09 +0000
Message-ID: <62172.c498364904@nixpkgs.nixlore.dev>
In-Reply-To: <62172@nixpkgs.nixlore.dev>
References: <62172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62172#issuecomment-498364904
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If not, please turn this into something conditional on the value of `networking.enableIPv6` in a NixOS module.

This would trigger a kernel rebuild and is therefore not desirable.

As [Debian has this enabled since 2010](https://salsa.debian.org/kernel-team/linux/commit/2f419e8f7be29cb067a91b86e5413362a2889164) I don't see a reason not to enable it by default. I doubt we have to deal with any fallout due to this change.
