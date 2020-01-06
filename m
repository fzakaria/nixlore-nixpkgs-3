From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdm: refactor to properly handle wayland sessions
Date: Mon, 06 Jan 2020 10:40:33 +0000
Message-ID: <76985.rc363241628@nixpkgs.nixlore.dev>
In-Reply-To: <76985.patch.d18ac2bca18e@nixpkgs.nixlore.dev>
References: <76985@nixpkgs.nixlore.dev> <76985.patch.d18ac2bca18e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76985#discussion_r363241628
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-session/default.nix b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
> @@ -48,6 +50,14 @@ stdenv.mkDerivation rec {
>        --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
>        --suffix XDG_DATA_DIRS : "${gnome3.gnome-shell}/share"\
>        --suffix XDG_CONFIG_DIRS : "${gnome3.gnome-settings-daemon}/etc/xdg"
> +  ''
> +  # We hide the GNOME sessions by default since gnome-session is a dependency of
> +  # GDM itself. If we do not hide them by default, it will show broken GNOME sessions
> +  # when GDM is enable without proper GNOME installation.
> +  + stdenv.lib.optionalString hiddenSessions ''

It might be better to move the desktop files to their own special output, eg. `gnome3.gnome-session.sessions`, this can then be used in `sessionPackages`. That way we won't need to duplicate the whole derivation. 

We could also simply remove `${gnome-session}/share` from the gnome-session wrapper[0](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/core/gnome-session/default.nix#L36). It's there so gnome-session can find its own `share/gnome-session/sessions/gnome.session`, which is now only necessary for the x11 fallback. Though I'm guessing it might be best to keep it for now as the fallback can be useful.
