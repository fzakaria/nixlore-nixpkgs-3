From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document wrapGAppsHook
Date: Sun, 04 Mar 2018 06:31:03 +0000
Message-ID: <16285.c370205727@nixpkgs.nixlore.dev>
In-Reply-To: <16285@nixpkgs.nixlore.dev>
References: <16285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16285#issuecomment-370205727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error occurs when you do not have any directory containing `glib-2.0/schemas/gschemas.compiled` in `XDG_DATA_DIRS` variable. One of the things `wrapGAppsHook` does is [adding `share/gsettings-schemas/$name`](https://github.com/NixOS/nixpkgs/blob/d8bc997dbe102fba9be39c7bc67e9e364859c961/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L26) (which usually contains the aforementioned file) of dependencies to `XDG_DATA_DIRS`. (Actually this happens in cooperation with [glib setup hook](https://github.com/NixOS/nixpkgs/blob/d8bc997dbe102fba9be39c7bc67e9e364859c961/pkgs/development/libraries/glib/setup-hook.sh#L5) via `$GSETTINGS_SCHEMAS_PATH` variable.)

Icon themes work in the same vein, only [`XDG_ICON_DIRS` variable](https://github.com/NixOS/nixpkgs/blob/d8bc997dbe102fba9be39c7bc67e9e364859c961/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L22) is used and it is populated by [`hicolor-icon-theme`’s setup hook](https://github.com/NixOS/nixpkgs/blob/d8bc997dbe102fba9be39c7bc67e9e364859c961/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh#L6) which is propagated to `gnome3.defaultIconTheme` ([`adwaita-icon-theme`](https://github.com/NixOS/nixpkgs/blob/d8bc997dbe102fba9be39c7bc67e9e364859c961/pkgs/desktops/gnome-3/core/adwaita-icon-theme/default.nix#L18)).

`hicolor-icon-theme` (XDG fallback theme) should be probably added to any GTK application that uses icons (I think that is every GTK applicaton nowadays due to CSD) but some applications require Adwaita because they use icons not in hicolor. Not sure if this functions correctly though, at least it should not according to my mental model of how icon theme selection works; I will need to read the relevant XDG spec before I can finish the documentation.
