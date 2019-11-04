From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Add the compressed file path for hydra.
Date: Mon, 04 Nov 2019 01:34:15 +0000
Message-ID: <72751.rc341886987@nixpkgs.nixlore.dev>
In-Reply-To: <72751.patch.c861f8083d96@nixpkgs.nixlore.dev>
References: <72751@nixpkgs.nixlore.dev> <72751.patch.c861f8083d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72751#discussion_r341886987
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -141,6 +141,7 @@ in
>  
>          echo "${pkgs.stdenv.buildPlatform.system}" > $out/nix-support/system
>          echo "file sd-image $img" >> $out/nix-support/hydra-build-products
> +        echo "file sd-image $img.bz2" >> $out/nix-support/hydra-build-products

For correctness' sake, shouldn't it be conditional? Just like the latter use.

```
        if test -n "$compressImage"; then
            ...
        fi
```
