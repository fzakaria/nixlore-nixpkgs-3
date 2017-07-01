From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Sat, 01 Jul 2017 17:53:12 +0000
Message-ID: <25724.rc125166181@nixpkgs.nixlore.dev>
In-Reply-To: <25724.patch.55208cc2e18b@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.patch.55208cc2e18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r125166181
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/pvgrub_image/default.nix b/pkgs/tools/misc/grub/pvgrub_image/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cp grub-${efiSystemsBuild.${stdenv.system}.target}-xen.bin $out/lib/grub-xen/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "PvGrub image for use for booting PV Xen guests";
> +
> +    longDescription =
> +      '' This package provides a PvGrub image for booting PV Xen guests

It's a long description, so just state Paravirtualization (PV).
