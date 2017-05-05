From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopManager service: Add wallpaper options
Date: Fri, 05 May 2017 12:52:03 +0000
Message-ID: <25496.rc114988596@nixpkgs.nixlore.dev>
In-Reply-To: <25496.patch.738447963046@nixpkgs.nixlore.dev>
References: <25496@nixpkgs.nixlore.dev> <25496.patch.738447963046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25496#discussion_r114988596
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -26,6 +26,31 @@ in
> [...]
>  
> +      wallpaper = {
> +        mode = mkOption {
> +          type = types.enum [ "center" "fill" "max" "scale" "tile" ];
> +          default = "scale";
> +          example = "fill";
> +          description = ''
> +            Wallpaper image mode:

I do not think there is any documentation about the fact that `~/.background-image` is used for the wallpaper image.
I think it would be good to make a follow-up patch to add this information as part of this description. What do you think?
