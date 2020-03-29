From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework iso boot: Use only grub2 and make it easer to add boot menu items
Date: Sun, 29 Mar 2020 09:17:13 +0000
Message-ID: <83585.rc399769538@nixpkgs.nixlore.dev>
In-Reply-To: <83585.rc399668913@nixpkgs.nixlore.dev>
References: <83585@nixpkgs.nixlore.dev> <83585.rc399668913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83585#discussion_r399769538
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -173,13 +107,24 @@ let
> [...]
>  
> -    insmod gfxterm
> -    insmod png
> +    # insmod gfxterm
> +    # insmod png
> +
> +    # TODO: fix this (re-load location where modules get pulled from)
> +    insmod /boot/grub/i386-pc/font.mod

set prefix=($root)... fixed it
