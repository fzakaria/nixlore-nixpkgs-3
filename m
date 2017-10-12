From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: clean up wifi firmware & default kernel modules
Date: Thu, 12 Oct 2017 14:30:59 +0000
Message-ID: <30172.rc144306681@nixpkgs.nixlore.dev>
In-Reply-To: <30172.rc143325767@nixpkgs.nixlore.dev>
References: <30172@nixpkgs.nixlore.dev> <30172.rc143325767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30172#discussion_r144306681
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -211,21 +206,11 @@ in
> [...]
>          "xhci_pci"
>          "usbhid"
> -        "hid_generic" "hid_lenovo"
> -        "hid_apple" "hid_logitech_dj" "hid_lenovo_tpkbd" "hid_roccat"
> +        "hid_generic" "hid_lenovo" "hid_apple" "hid_roccat"
>  
>          # Misc. keyboard stuff.
>          "pcips2" "atkbd" "i8042"

I've investigated a bit but wasn't able to find any information. It's safer to keep it around for now IMHO.
