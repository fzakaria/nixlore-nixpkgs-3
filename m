From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.29 -> 0.30
Date: Mon, 02 Oct 2017 08:37:15 +0000
Message-ID: <30018.rc142081622@nixpkgs.nixlore.dev>
In-Reply-To: <30018.rc142080437@nixpkgs.nixlore.dev>
References: <30018@nixpkgs.nixlore.dev> <30018.rc142080437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30018#discussion_r142081622
X-GitHub-Login: Mic92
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

I actually only restored the previous behavior. Do we have any name collision with gawk and busybox?
