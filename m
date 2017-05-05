From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopManager service: Add wallpaper options
Date: Fri, 05 May 2017 14:37:35 +0000
Message-ID: <25496.rc115011453@nixpkgs.nixlore.dev>
In-Reply-To: <25496.rc114988596@nixpkgs.nixlore.dev>
References: <25496@nixpkgs.nixlore.dev> <25496.rc114988596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25496#discussion_r115011453
X-GitHub-Login: TomSmeets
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

Yes, I agree.
It took me a while to figure out how to set the background image.

The background image path should probably be an option.
This would add the possibility of multiple images, one for each monitor. (with `combineScreens` disabled)
