From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Tue, 18 Apr 2017 02:56:02 +0000
Message-ID: <24964.rc111862185@nixpkgs.nixlore.dev>
In-Reply-To: <24964.patch.f1708a9d7d79@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev> <24964.patch.f1708a9d7d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#discussion_r111862185
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -33,117 +33,157 @@
> [...]
> -          # If the source name contains '*', perform globbing.
> -          mkdir -p /mnt/$target
> -          for fn in $source; do
> -            rsync -a --no-o --no-g "$fn" /mnt/$target/
> -          done
> +      # Set up core system link, GRUB, etc.
> +      NIXOS_INSTALL_BOOTLOADER=1 chroot $mountPoint /nix/var/nix/profiles/system/bin/switch-to-configuration boot
> +      chroot $mountPoint /nix/var/nix/profiles/system/activate

Should I be calling the activation script here?
