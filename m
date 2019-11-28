From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 21:39:05 +0000
Message-ID: <74242.rc351930866@nixpkgs.nixlore.dev>
In-Reply-To: <74242.patch.5b8e515add8e@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.patch.5b8e515add8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351930866
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    for f in "$out/bin/"*; do
> +      wrapProgram "$f" \
> +        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
> +        --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
> +        --suffix XDG_DATA_DIRS : "${cinnamon-desktop}/share" \
> +        --suffix XDG_DATA_DIRS : "${cinnamon-settings-daemon}/etc/xdg"
> +    done
> +  '';

This shouldn't be needed.

However you do need to add `cinnanmon-settings-daemon` for xdg autostarts.
We do the same for gnome-session
* https://github.com/NixOS/nixpkgs/blob/d7b63dc4cef96b184aa29bd136704b8b22c9b838/pkgs/desktops/gnome-3/core/gnome-session/default.nix#L50

see https://nixos.org/nixpkgs/manual/#ssec-gnome-hooks ` You can also pass additional arguments to makeWrapper using gappsWrapperArgs in preFixup hook:`
