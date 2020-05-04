From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add basic test
Date: Mon, 04 May 2020 20:31:39 +0000
Message-ID: <85029.rc419709723@nixpkgs.nixlore.dev>
In-Reply-To: <85029.rc419666872@nixpkgs.nixlore.dev>
References: <85029@nixpkgs.nixlore.dev> <85029.rc419666872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85029#discussion_r419709723
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -189,9 +189,14 @@ let
> [...]
>            echo '(hd0) /dev/vda' > /boot/grub/device.map
>  
> -          # Install GRUB and generate the GRUB boot menu.
> +          # Install bootloader
>            touch /etc/NIXOS
>            mkdir -p /nix/var/nix/profiles
> +          ln -s ${config.system.build.toplevel} /nix/var/nix/profiles/system-1-link
> +          ln -s /nix/var/nix/profiles/system-1-link /nix/var/nix/profiles/system

Nope. Normally, this is done by `nixos-rebuild` which uses `nix-env -p /nix/var/nix/profile/system --set ...` before running `switch-to-configuration`.
