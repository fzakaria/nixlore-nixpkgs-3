From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework iso boot: Use only grub2 and make it easer to add boot menu items
Date: Sat, 28 Mar 2020 14:35:19 +0000
Message-ID: <83585.rc399669019@nixpkgs.nixlore.dev>
In-Reply-To: <83585.patch.0d0cc1c2911a@nixpkgs.nixlore.dev>
References: <83585@nixpkgs.nixlore.dev> <83585.patch.0d0cc1c2911a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83585#discussion_r399669019
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
> @@ -29,39 +31,113 @@ addPath() {
> [...]
> +
> +  # TODO: fix this hack to REALLY skip fsprobe
> +  "$grubEfi/bin/grub-install" \
> +      --target=x86_64-efi \
> +      --efi-directory=$PWD/append/EFI \
> +      --boot-directory=$PWD/append/boot \
> +      --no-nvram \
> +      --skip-fs-probe \

same as above
