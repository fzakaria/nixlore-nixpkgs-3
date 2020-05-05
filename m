From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Tue, 05 May 2020 14:57:07 +0000
Message-ID: <66856.rc420175622@nixpkgs.nixlore.dev>
In-Reply-To: <66856.rc419663424@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.rc419663424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r420175622
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -10,39 +10,37 @@ stdenv.mkDerivation {
> [...]
> +    sed -i /DEFAULT_PROFILE_DIR/d conf/Makefile.in
> +    substituteInPlace scripts/lvm2_activation_generator_systemd_red_hat.c \
> +      --replace /usr/bin/udevadm /run/current-system/systemd/bin/udevadm
>  
> -  # https://github.com/NixOS/nixpkgs/pull/52597
> -  # gcc: error: ../../device_mapper/libdevice-mapper.a: No such file or directory
> -  enableParallelBuilding = false;
> +    substituteInPlace make.tmpl.in --replace "@systemdsystemunitdir@" "${placeholder "out"}/lib/systemd/system"

You're right. pushed a fixup commit.
