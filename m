From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Mon, 07 Oct 2019 15:58:02 +0000
Message-ID: <67232.rc332101768@nixpkgs.nixlore.dev>
In-Reply-To: <67232.rc321122867@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev> <67232.rc321122867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#discussion_r332101768
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -132,8 +132,9 @@ if [[ -z $noBootLoader ]]; then
>      echo "installing the boot loader..."
>      # Grub needs an mtab.
>      ln -sfn /proc/mounts $mountPoint/etc/mtab
> -    NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -- /run/current-system/bin/switch-to-configuration boot
> +    export NIXOS_INSTALL_BOOTLOADER=1
>  fi
> +nixos-enter --root "$mountPoint" -- /run/current-system/bin/switch-to-configuration boot

Hm, why not simply *not* pass the `--no-bootloader` flag? Seems to me that you *do* want to install the boot loader (i.e. the creation of `/sbin/init`) here.
