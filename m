From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework iso boot: Use only grub2 and make it easer to add boot menu items
Date: Mon, 30 Mar 2020 23:29:20 +0000
Message-ID: <83585.rc400554879@nixpkgs.nixlore.dev>
In-Reply-To: <83585.patch.0d0cc1c2911a@nixpkgs.nixlore.dev>
References: <83585@nixpkgs.nixlore.dev> <83585.patch.0d0cc1c2911a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83585#discussion_r400554879
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
> @@ -115,16 +193,17 @@ xorriso="xorriso
> [...]
> -    else
> -        isohybrid $out/iso/$isoName
> -    fi
> -fi
> +#if test -n "$usbBootable"; then
> +#    echo "Making image hybrid..."
> +#    if test -n "$efiBootable"; then
> +#        isohybrid --uefi $out/iso/$isoName

This may or may not be relevant
