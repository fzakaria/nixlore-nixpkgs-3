From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add SOPINE / PINE A64-LTS bootloader
Date: Sat, 17 Mar 2018 12:16:11 +0000
Message-ID: <32553.c373915787@nixpkgs.nixlore.dev>
In-Reply-To: <32553@nixpkgs.nixlore.dev>
References: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553#issuecomment-373915787
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this took so long. Apparently the problem on the U-Boot side was much thornier than I expected. But, now there is a patch series from Andre Przywara posted upstream at http://patchwork.ozlabs.org/cover/880198/ which adds proper SoPine support to U-Boot. I expect that will land upstream in 2018.05 but I've picked it here as a patch series in https://github.com/dezgeg/nixpkgs/tree/uboot-aarch64 (or a prebuilt one at
http://cs.helsinki.fi/u/tmtynkky/sopine-u-boot-sunxi-with-spl.bin). Can you test if that works?

Note, U-Boot 2018.05 will also have Allwinner builds produce `u-boot-sunxi-with-spl.bin` on 64-bit boards just like on 32-bit boards, so I've changed the Nix expression to match. On SD cards it's installed like `dd if=u-boot-sunxi-with-spl.bin of=/dev/sdX bs=8k seek=1` just like on the 32-bit boards. Do let me know if the split files `sunxi-spl.bin` and `u-boot.itb` files are needed for something else so I will add them back.
