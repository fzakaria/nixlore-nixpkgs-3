From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Wed, 19 Apr 2017 18:14:28 +0000
Message-ID: <24964.rc112276198@nixpkgs.nixlore.dev>
In-Reply-To: <24964.rc111862185@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev> <24964.rc111862185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#discussion_r112276198
X-GitHub-Login: cstrahan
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

As opposed to not calling `activate` at all? Was the activation script called in the previous flow?
