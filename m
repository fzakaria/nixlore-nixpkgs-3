From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64, ubootRockPro64: use upstream U-Boot
Date: Sat, 30 Nov 2019 17:38:06 +0000
Message-ID: <74580.c560002091@nixpkgs.nixlore.dev>
In-Reply-To: <74580@nixpkgs.nixlore.dev>
References: <74580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74580#issuecomment-560002091
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `CONFIG_MISC_INIT_R=y` [enables the code](https://github.com/u-boot/u-boot/blob/9a0cbae22a613dfd55e15565785749b74c19fdf0/arch/arm/mach-rockchip/board.c#L161) that generates the MAC address from the cpuid. The algorithm takes the first 6 bytes of the SHA256 hash of the cpuid string and then sets a couple of bits to make sure its a valid MAC address.

Interestingly, once I enabled `CONFIG_MISC_INIT_R`, I got a different address from what I had with the rockchip U-Boot. It turns out that the rockchip U-Boot didn't read the cpuid correctly, and always set it to `00000000000000000000000000000000`, resulting in the MAC address `86:e0:c0:ea:fa:a9`
