From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Thu, 12 Sep 2019 18:09:37 +0000
Message-ID: <68265.rc323879288@nixpkgs.nixlore.dev>
In-Reply-To: <68265.patch.cc5baf2d8671@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev> <68265.patch.cc5baf2d8671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#discussion_r323879288
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
> @@ -0,0 +1,51 @@
> [...]
> +    # U-Boot used to need this to work, regardless of whether UART is actually used or not.
> +    # TODO: check when/if this can be removed.
> +    enable_uart=1
> +
> +    # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
> +    # when attempting to show low-voltage or overtemperature warnings.
> +    avoid_warnings=1
> +  '';

We *probably* want to remove the u-boot specifics from that config.txt. I would look at the minimal requirements for an aarch64 boot and only include those options.
