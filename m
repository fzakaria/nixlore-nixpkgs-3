From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-beta module: add missing pieces
Date: Sun, 04 Nov 2018 01:37:07 +0000
Message-ID: <49687.rc230572810@nixpkgs.nixlore.dev>
In-Reply-To: <49687.rc230572766@nixpkgs.nixlore.dev>
References: <49687@nixpkgs.nixlore.dev> <49687.rc230572766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49687#discussion_r230572810
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -20,13 +29,30 @@ in {
> [...]
> +      example = ''
> +        export SDL_VIDEODRIVER=wayland
> +        # needs qt5.qtwayland in systemPackages
> +        export QT_QPA_PLATFORM=wayland
> +        export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
> +        # Fix for some Java AWT applications (e.g. Android Studio),
> +        # use this if they aren't displayed properly:
> +        export _JAVA_AWT_WM_NONREPARENTING=1

@colemickens Should be picked by default https://github.com/swaywm/sway/wiki/Running-programs-natively-under-wayland#gtk-30
