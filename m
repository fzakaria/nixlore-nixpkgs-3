From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Thu, 04 Oct 2018 23:24:25 +0000
Message-ID: <45030.rc222856290@nixpkgs.nixlore.dev>
In-Reply-To: <45030.patch.21bb1fa004aa@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev> <45030.patch.21bb1fa004aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#discussion_r222856290
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -72,7 +72,7 @@ installPhase() {
>          mkdir -p $bin/lib/xorg/modules/drivers
>          cp -p nvidia_drv.so $bin/lib/xorg/modules/drivers
>          mkdir -p $bin/lib/xorg/modules/extensions
> -        cp -p libglx.so.* $bin/lib/xorg/modules/extensions
> +        cp -p libglxserver_nvidia.so* $bin/lib/xorg/modules/extensions

Note: While this filename might have changed in the new version, it did not in 390, but the builder script has to work with both. Changing it to `libglx*.so*` works with both.
