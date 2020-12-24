From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Thu, 24 Dec 2020 01:12:31 +0000
Message-ID: <79370.c750689505@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-750689505
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had another excursion into building device tree overlays with NixOS.

I wanted to use `GPIO_ACTIVE_LOW` and include `#include <dt-bindings/gpio/gpio.h>` for this.

After some time of debugging and `dtc` complaining about syntax errors, I realized `#include` directives are resolved in the kernel and u-boot by the C preprocessor, and dtc doesn't know anything about it.

I tried adding support for this into `nixos/modules/hardware/device-tree.nix`, essentially just running `$CC -E -I$kernelSrc/scripts/dtc/include-prefixes` before running `dtc`, but gave up in finding the right set of cli arguments to pass to $CC by staring at other Makefiles.

Maybe someone in here feels a bit more brave and wants to add this. It'd certainly be very useful.
