From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use overlayfs by default for netboot and iso
Date: Mon, 19 Feb 2018 16:23:54 +0000
Message-ID: <35188.rc169121998@nixpkgs.nixlore.dev>
In-Reply-To: <35188.patch.0c20feb231eb@nixpkgs.nixlore.dev>
References: <35188@nixpkgs.nixlore.dev> <35188.patch.0c20feb231eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35188#discussion_r169121998
X-GitHub-Login: dezgeg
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

This interface really shouldn't depend on the detail that the initrd mounts the root on `/mnt-root`, because it would make it inconsistent when specifying overlayfs mounts that should _not_ get mounted in initrd.

Instead, I suppose the bash code below that creates the directories should prepend `/mnt-root` at runtime.
