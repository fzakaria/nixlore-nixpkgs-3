From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-uboot: Init
Date: Mon, 02 Apr 2018 17:08:39 +0000
Message-ID: <38342.rc178591781@nixpkgs.nixlore.dev>
In-Reply-To: <38342@nixpkgs.nixlore.dev>
References: <38342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38342#discussion_r178591781
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi-uboot/builder.sh b/nixos/modules/system/boot/loader/raspberrypi-uboot/builder.sh
> @@ -0,0 +1,24 @@
> +#! @bash@/bin/sh -e
> +
> +# Delete old boot folder content
> +rm -rf /boot/*

Oh, that looks a bit scary. Can you make updating the boot files a bit more "atomic". (Disclaimer: I haven't looked at how other raspi distros do this.)
