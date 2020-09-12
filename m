From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Request ZFS/LUKS passwords via Plymouth
Date: Sat, 12 Sep 2020 16:15:09 +0000
Message-ID: <88789.rc487424405@nixpkgs.nixlore.dev>
In-Reply-To: <88789.rc464968577@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev> <88789.rc464968577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789#discussion_r487424405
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

In https://github.com/NixOS/nixpkgs/pull/95358, we have stopped using versioned configs altogether.
