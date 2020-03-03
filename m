From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Tue, 03 Mar 2020 22:32:09 +0000
Message-ID: <78090.rc387334844@nixpkgs.nixlore.dev>
In-Reply-To: <78090.patch.febcf75be6a8@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev> <78090.patch.febcf75be6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#discussion_r387334844
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
> @@ -18,14 +18,22 @@
> [...]
>    # so we don't want to provide the installation configuration.nix.
>    installer.cloneConfig = false;
> +
> +	fileSystems = lib.mkForce {
> +		"/boot" = {
> +			device = "/dev/disk/by-label/FIRMWARE";
> +			fsType = "vfat";
> +		};

This was changed in #62462, I think mostly because `/boot` can get quite big if it stores multiple versions of the kernel. @samueldr, you authored the original PR and you've commented here, but have not addressed this particular difference. Any thoughts?
