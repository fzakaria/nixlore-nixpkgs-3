From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Thu, 05 Sep 2019 20:12:53 +0000
Message-ID: <67232.rc321459954@nixpkgs.nixlore.dev>
In-Reply-To: <67232.rc321122867@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev> <67232.rc321122867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#discussion_r321459954
X-GitHub-Login: ck3d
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

We have to ensure that _/sbin/init_ is available, otherwise _machinectl_ do not know per default what to start.
The NixOS option _boot.loader.initScript.enable_ setups _system.build.installBootLoader_, which creates /sbin/init.
I called _switch-to-configuration_ to get the script executed.

Do you see a better way to solve this issue?
