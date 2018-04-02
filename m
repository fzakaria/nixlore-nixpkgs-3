From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Mon, 02 Apr 2018 18:52:55 +0000
Message-ID: <38342.rc178618790@nixpkgs.nixlore.dev>
In-Reply-To: <38342.rc178591781@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev> <38342.rc178591781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#discussion_r178618790
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi-uboot/builder.sh b/nixos/modules/system/boot/loader/raspberrypi-uboot/builder.sh
> @@ -0,0 +1,24 @@
> +#! @bash@/bin/sh -e
> +
> +# Delete old boot folder content
> +rm -rf /boot/*

Why not move the old files to `/boot/old` or similar like it is done in [raspberrypi loader](https://github.com/bkchr/nixpkgs/blob/f49357cb5cddb545ff8d64132fae3723f8a3d41c/nixos/modules/system/boot/loader/raspberrypi/builder.sh#L16)?
