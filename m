From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minor initrd improvements
Date: Wed, 19 Dec 2018 22:26:56 +0000
Message-ID: <47665.rc243097831@nixpkgs.nixlore.dev>
In-Reply-To: <47665@nixpkgs.nixlore.dev>
References: <47665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47665#discussion_r243097831
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -221,7 +221,7 @@ in
>          "xhci_pci"
>          "usbhid"
>          "hid_generic" "hid_lenovo" "hid_apple" "hid_roccat"
> -        "hid_logitech_hidpp" "hid_logitech_dj"
> +        "hid_logitech_hidpp" "hid_logitech_dj" "hid_cherry"

IMHO it's wrong to add a whole bunch of kernel modules to everybody's initrd. Instead `nixos-generate-config` should emit the required configuration in `hardware-configuration.nix`.

You may want to add `hid_cherry` to the initrd of the installation CD, though.
