From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.29 -> 0.30
Date: Mon, 02 Oct 2017 08:33:45 +0000
Message-ID: <30018.rc142080437@nixpkgs.nixlore.dev>
In-Reply-To: <30018.patch.2354e0f05a1c@nixpkgs.nixlore.dev>
References: <30018@nixpkgs.nixlore.dev> <30018.patch.2354e0f05a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30018#discussion_r142080437
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/grow-partition.nix b/nixos/modules/virtualisation/grow-partition.nix
> @@ -24,7 +24,12 @@ with lib;
> [...]
>        copy_bin_and_libs ${pkgs.utillinux}/sbin/sfdisk
>        copy_bin_and_libs ${pkgs.utillinux}/sbin/lsblk
> -      cp -v ${pkgs.cloud-utils}/bin/.growpart-wrapped $out/bin/growpart
> +
> +      substitute "${pkgs.cloud-utils}/bin/.growpart-wrapped" "$out/bin/growpart" \
> +        --replace "${pkgs.bash}/bin/sh" "/bin/sh" \
> +        --replace "awk" "gawk" \
> +        --replace "sed" "gnused"

This looks strange: you copy `bin/sed` and then replace sed with gnused. And why don't we copy `bin/awk`?
