From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: compress make-ext4-fs with zstd
Date: Fri, 13 Dec 2019 23:39:46 +0000
Message-ID: <75592.rc357872103@nixpkgs.nixlore.dev>
In-Reply-To: <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
References: <75592@nixpkgs.nixlore.dev> <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75592#discussion_r357872103
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -141,16 +143,19 @@ in
>  
>          echo "${pkgs.stdenv.buildPlatform.system}" > $out/nix-support/system
>          if test -n "$compressImage"; then
> -          echo "file sd-image $img.bz2" >> $out/nix-support/hydra-build-products
> +          echo "file sd-image $img.zst" >> $out/nix-support/hydra-build-products

Leftover zstd change still present.
