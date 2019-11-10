From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: Add Raspberry Pi 4 build
Date: Sun, 10 Nov 2019 21:55:21 +0000
Message-ID: <70796.c552238845@nixpkgs.nixlore.dev>
In-Reply-To: <70796@nixpkgs.nixlore.dev>
References: <70796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70796#issuecomment-552238845
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is blocked until there is a `bcm2711-rpi-4-b.dts` from mainline.

With the current state of this branch, adding a `bcm2711-rpi-4-b.dtb` to the root of the FIRMWARE partition of the sd_image will make u-boot successfully boot. Though, since mainline kernel does not yet have the rpi 4 device tree, it fails to continue booting.

This might be a bigger issue since it's looking like the next LTS (5.4) will not have rpi 4 support. In this situation, building the firmware partition may differ depending on the kernel it is built with. Or, alternatively, depend on a mainline latest kernel build in addition to last LTS. Or, final alternative, is that u-boot imports the kernel device trees (as they usually do) with an rpi-4 dts, and then everything is fine and self-contained.
