From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add a menu launcher for the NixOS manual
Date: Mon, 13 Mar 2017 22:18:33 +0000
Message-ID: <23861.rc105786223@nixpkgs.nixlore.dev>
In-Reply-To: <23861.rc105778478@nixpkgs.nixlore.dev>
References: <23861@nixpkgs.nixlore.dev> <23861.rc105778478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23861#discussion_r105786223
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-manual.nix b/nixos/modules/services/misc/nixos-manual.nix
> @@ -58,6 +58,15 @@ let
> [...]
>  
> +  desktopItem = pkgs.makeDesktopItem {
> +    name = "nixos-manual";
> +    desktopName = "NixOS Manual";
> +    genericName = "View NixOS documentation in a web browser";
> +    # TODO: find a better icon (Nix logo + help overlay?)
> +    icon = "system-help";
> +    exec = "xdg-open ${entry}";

Desktop entries [specifically allow URLs](https://standards.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html#recognized-keys), so I guess we might just use `file://${entry}` URL instead of `xdg-open`.
