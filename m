From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Request ZFS/LUKS passwords via Plymouth
Date: Tue, 04 Aug 2020 10:58:44 +0000
Message-ID: <88789.rc464968577@nixpkgs.nixlore.dev>
In-Reply-To: <88789.patch.70f8ca8da527@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev> <88789.patch.70f8ca8da527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789#discussion_r464968577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -131,6 +131,15 @@ in
> [...]
> +
> +      mkdir -p $out/usr/share/fonts/truetype
> +      mkdir -p $out/etc/fonts/2.11/conf.d
> +      cp -r ${pkgs.cantarell-fonts}/share/fonts/cantarell/Cantarell-{Thin,Regular}.otf $out/usr/share/fonts/truetype
> +      cp -r ${pkgs.dejavu_fonts.minimal}/share/fonts/truetype/DejaVuSans.ttf $out/usr/share/fonts/truetype
> +
> +      cp ${pkgs.fontconfig.out}/share/fontconfig/conf.avail/60-latin.conf $out/etc/fonts/2.11/conf.d
> +      cp ${pkgs.fontconfig.out}/etc/fonts/fonts.conf $out/etc/fonts/2.11

This will break with #73795, since fontconfig now includes configuration from `${fontconfig}/etc/fonts/conf.d`, which is not in allowed references:

```
output '/nix/store/4gkpl38kjw3qskfz5gy7f74ahlps04c7-extra-utils' is not allowed to refer to the following paths:
  /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92
```
