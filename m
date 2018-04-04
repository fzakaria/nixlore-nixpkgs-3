From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Wed, 04 Apr 2018 20:06:45 +0000
Message-ID: <38342.rc179266376@nixpkgs.nixlore.dev>
In-Reply-To: <38342.r109479725@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev> <38342.r109479725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#discussion_r179266376
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi-uboot/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi-uboot/raspberrypi.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +        # U-Boot used to need this to work, regardless of whether UART is actually used or not.
> +        # TODO: check when/if this can be removed.
> +        enable_uart=1
> +
> +        # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
> +        # when attempting to show low-voltage or overtemperature warnings.
> +        avoid_warnings=1

It would be nice to be able to change the content of the `config.txt` via the module option.
