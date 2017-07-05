From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Wed, 05 Jul 2017 11:50:29 +0000
Message-ID: <25724.rc125621795@nixpkgs.nixlore.dev>
In-Reply-To: <25724.patch.55208cc2e18b@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.patch.55208cc2e18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r125621795
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/pvgrub_image/default.nix b/pkgs/tools/misc/grub/pvgrub_image/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  configs = ./configs;
> +
> +  buildInputs = [ grub2_xen ];
> +
> +  buildCommand = ''
> +    cp "${configs}"/* .
> +    tar -cf memdisk.tar grub.cfg
> +    # We include all modules except all_video.mod as otherwise grub will fail printing "no symbol table"

https://wiki.xenproject.org/wiki/Xen_EFI lists all_video.mod in one particular configuration, so your statement doesn't seem precise enough.
