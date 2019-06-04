From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lvm2: cleanup & fix eval error when systemd=null
Date: Tue, 04 Jun 2019 13:05:19 +0000
Message-ID: <62660.rc290285019@nixpkgs.nixlore.dev>
In-Reply-To: <62660.patch.ecd693153f2b@nixpkgs.nixlore.dev>
References: <62660@nixpkgs.nixlore.dev> <62660.patch.ecd693153f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62660#discussion_r290285019
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -33,17 +33,16 @@ stdenv.mkDerivation {
> [...]
>        sed -i /DEFAULT_SYS_DIR/d Makefile.in
>        sed -i /DEFAULT_PROFILE_DIR/d conf/Makefile.in
> +    '' + stdenv.lib.optionalString (systemd != null) ''
> +      substituteInPlace scripts/lvm2_activation_generator_systemd_red_hat.c \
> +        --replace /usr/bin/udevadm ${systemd}/bin/udevadm
>      '';
>  
>    # gcc: error: ../../device_mapper/libdevice-mapper.a: No such file or directory

Oops, forgot to remove this comment ...
