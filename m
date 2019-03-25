From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evince: enable all backends
Date: Mon, 25 Mar 2019 21:48:51 +0000
Message-ID: <58277.rc268866434@nixpkgs.nixlore.dev>
In-Reply-To: <58277.rc268859549@nixpkgs.nixlore.dev>
References: <58277@nixpkgs.nixlore.dev> <58277.rc268859549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58277#discussion_r268866434
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/evince/default.nix b/pkgs/desktops/gnome-3/core/evince/default.nix
> @@ -66,13 +84,30 @@ stdenv.mkDerivation rec {
>      libsecret
>      librsvg
>      adwaita-icon-theme
> +    dbus

`glib` based apps usually rely on its `gdbus` implementation instead of `libdbus`. I would only expect `dbus-1` to be needed for finding the service directory. And apparently it [is](https://gitlab.gnome.org/GNOME/evince/blob/78a97647a293bdb989b8419bb301f87298a89ca8/meson.build#L185). Can we add a comment stating so?
