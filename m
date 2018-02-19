From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use overlayfs by default for netboot and iso
Date: Mon, 19 Feb 2018 16:25:17 +0000
Message-ID: <35188.rc169122334@nixpkgs.nixlore.dev>
In-Reply-To: <35188.rc169121998@nixpkgs.nixlore.dev>
References: <35188@nixpkgs.nixlore.dev> <35188.rc169121998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35188#discussion_r169122334
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -311,17 +315,27 @@ in
> [...]
>          device = "unionfs";
>          options = [ "allow_other" "cow" "nonempty" "chroot=/mnt-root" "max_files=32768" "hide_meta_files" "dirs=/nix/.rw-store=rw:/nix/.ro-store=ro" ];
> +      }
> +      else
> +      { fsType = "overlay";
> +        device = "overlay";
> +        options = [
> +          "lowerdir=/mnt-root/nix/.ro-store"

The thing is this need to be passed to mount options like so as there's no chroot option.
