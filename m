From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.hardware.onlykey configuration option
Date: Sun, 18 Mar 2018 12:36:22 +0000
Message-ID: <33794.rc175287506@nixpkgs.nixlore.dev>
In-Reply-To: <33794.rc175277725@nixpkgs.nixlore.dev>
References: <33794@nixpkgs.nixlore.dev> <33794.rc175277725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33794#discussion_r175287506
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/onlykey.nix b/nixos/modules/hardware/onlykey.nix
> @@ -0,0 +1,73 @@
> [...]
> +      # Or use the alternate way (from this forum message) to download and install:
> +      #   https://forum.pjrc.com/threads/45595?p=150445&viewfull=1#post150445
> +      #
> +      # After this file is installed, physically unplug and reconnect Teensy.
> +      #
> +      ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
> +      ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
> +      SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", MODE:="0666"

Looking at other packages it looks like that'd require creating a new udev file with an earlier precedence. Is this what you want me to do?
