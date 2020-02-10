From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp / xournal++ crashes at startup
Date: Mon, 10 Feb 2020 15:52:38 +0000
Message-ID: <63715.c584190089@nixpkgs.nixlore.dev>
In-Reply-To: <63715@nixpkgs.nixlore.dev>
References: <63715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63715#issuecomment-584190089
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KoviRobi

> I guess it's mostly a question of icons are large (ish) and we don't want to install unnecessary icons. I am pro the image-missing solution, provided we also document it somewhere (not sure if NixOS manual is the best place, could apply to non-NixOS nix installations, so the Nix manual).

This is indeed the primary reason, see the discussion in #43150.

@andrew-d 

> * Unconditionally wrap `xournalpp` with some icon theme; I'm not sure how this interacts with allowing users to still customize things themselves.

Customization is still possible (the theme used will be still the one set in profile, defaulting to Adwaita), the closure is the main concern.

> * Fix GTK+ to not crash if the icon is missing; I don't know how to do this

I talked with GTK devs on IRC a few days ago and they also said that GTK should use the [image-missing from GTK](https://gitlab.gnome.org/GNOME/gtk/blob/3.24.13/gtk/icons/16x16/status/image-missing.png) and the [source code](https://gitlab.gnome.org/GNOME/gtk/blob/3.24.12/gtk/gtkiconhelper.c#L490) looks like that is what should be happening but to no avail.

Actually, it seems to somewhat work – try running `env XDG_DATA_DIRS= (nix-build -A gtk3.dev --no-out-link)/bin/gtk3-icon-browser`, it will have the `image-missing` in the CSD.

> * Maybe create an "empty" icon theme that's always linked by default and contains only the `image-missing.png` image?

Brilliant idea. This would be an acceptable compromise, I think, until it is fixed in GTK. We should probably use `fetchurl { url = "https://gitlab.gnome.org/GNOME/gtk/blob/3.24.13/gtk/icons/16x16/status/image-missing.png"; }` to avoid depending on Adwaita, and add it to `hicolor-icon-theme` instead of new theme. Then we can add the icon theme to `wrapGAppsHook`.

> * Try to detect this case in `xournalpp` or other utilities and throw an error; I could probably write a wrapper that searched `XDG_ICON_DIRS`, but I'm not 100% sure this works, and it feels too hacky.

We might still want something like this to let users know they should install an icon theme. But we can worry about that once we prevent the crash.
