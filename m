From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add a menu launcher for the NixOS manual
Date: Mon, 13 Mar 2017 21:37:54 +0000
Message-ID: <23861.rc105778478@nixpkgs.nixlore.dev>
In-Reply-To: <23861.patch.638e1b82439e@nixpkgs.nixlore.dev>
References: <23861@nixpkgs.nixlore.dev> <23861.patch.638e1b82439e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23861#discussion_r105778478
X-GitHub-Login: benley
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

hm. Can I actually assume that xdg-open will be present if this is used?
