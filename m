From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add basic test
Date: Mon, 04 May 2020 19:15:02 +0000
Message-ID: <85029.rc419666999@nixpkgs.nixlore.dev>
In-Reply-To: <85029.patch.37676e77cb5a@nixpkgs.nixlore.dev>
References: <85029@nixpkgs.nixlore.dev> <85029.patch.37676e77cb5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85029#discussion_r419666999
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -189,9 +189,14 @@ let
> [...]
> -          # Install GRUB and generate the GRUB boot menu.
> +          # Install bootloader
>            touch /etc/NIXOS
>            mkdir -p /nix/var/nix/profiles
> +          ln -s ${config.system.build.toplevel} /nix/var/nix/profiles/system-1-link
> +          ln -s /nix/var/nix/profiles/system-1-link /nix/var/nix/profiles/system
> +          export NIXOS_INSTALL_BOOTLOADER=1
> +          export SYSTEMD_RELAX_ESP_CHECKS=1

This needs a comment what we do here, and why.
