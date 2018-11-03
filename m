From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-beta module: add missing pieces
Date: Sat, 03 Nov 2018 12:51:08 +0000
Message-ID: <49687.rc230554166@nixpkgs.nixlore.dev>
In-Reply-To: <49687.patch.15c2fb7ba17b@nixpkgs.nixlore.dev>
References: <49687@nixpkgs.nixlore.dev> <49687.patch.15c2fb7ba17b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49687#discussion_r230554166
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -20,13 +29,27 @@ in {
> [...]
> +    extraSessionCommands = mkOption {
> +      type = types.lines;
> +      default = "";
> +      example = ''
> +        export SDL_VIDEODRIVER=wayland
> +        # needs qt5.qtwayland in systemPackages
> +        export QT_QPA_PLATFORM=wayland
> +        export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"

Needed to prepare environment. xkb options moved to sway config in sway-beta, so add another example here. Also mentioned in official wiki https://github.com/swaywm/sway/wiki#disabling-client-side-qt-decorations
