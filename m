From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-beta module: add missing pieces
Date: Sat, 03 Nov 2018 16:54:55 +0000
Message-ID: <49687.rc230560945@nixpkgs.nixlore.dev>
In-Reply-To: <49687.patch.15c2fb7ba17b@nixpkgs.nixlore.dev>
References: <49687@nixpkgs.nixlore.dev> <49687.patch.15c2fb7ba17b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49687#discussion_r230560945
X-GitHub-Login: primeos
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

Mind adding the following or something similar to the examples (https://github.com/swaywm/sway/wiki/Running-programs-natively-under-wayland#java-under-xwayland)?:

```
# Fix for some Java AWT applications (e.g. Android Studio),
# use this if they aren't displayed properly:
export _JAVA_AWT_WM_NONREPARENTING=1
```

Without this e.g. Android-Studio won't be displayed properly (no content is shown after opening a project, only the window itself is visible). (We could also add it to the defaults but I'm not sure if there are any drawbacks.)
