From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchwork: fix GTK file selection dialog
Date: Sat, 28 Mar 2020 19:34:44 +0000
Message-ID: <83410.c605508470@nixpkgs.nixlore.dev>
In-Reply-To: <83410@nixpkgs.nixlore.dev>
References: <83410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83410#issuecomment-605508470
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This uses a `buildFHSUserEnv` under the hood - I'd expect things to just work out of the box inside one ot these, so wrapGappsHook or other custom wrapping shouldn't be necessary at all.
> > @jtojnar, @tilpner, could you take a look?
> 
> I have little knowledge about how gsettings is supposed to work, and what this gschema.compiled is.
> Here's how you can play with the FHS env interactively:
> 
> ```
> $ APPIMAGE_DEBUG_EXEC=bash /nix/store/md7rlyjkkzl84pimmwmh3qs986czs1rf-Patchwork-3.17.6/bin/ssb-patchwork
> bash-4.4$ find -L /usr/share/gsettings-schemas
> /usr/share/gsettings-schemas
> /usr/share/gsettings-schemas/gtk+3-3.24.14
> /usr/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0
> /usr/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0/schemas
> /usr/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0/schemas/org.gtk.Settings.Debug.gschema.xml
> /usr/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0/schemas/org.gtk.Settings.EmojiChooser.gschema.xml
> /usr/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0/schemas/org.gtk.Demo.gschema.xml
> /usr/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0/schemas/gschemas.compiled
> /usr/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0/schemas/org.gtk.Settings.FileChooser.gschema.xml
> /usr/share/gsettings-schemas/gtk+3-3.24.14/glib-2.0/schemas/org.gtk.Settings.ColorChooser.gschema.xml
> bash-4.4$ echo $XDG_DATA_DIRS
> /home/tilpner/.nix-profile/share:/etc/profiles/per-user/tilpner/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
> ```
> 
> It seems like a version of gschemas.compiled is installed, but buildFHSUserEnv might not set XDG_DATA_DIRS at all. If it's supposed to, you can try adding
> 
> ```
> profile = ''
>   export XDG_DATA_DIRS=/usr/share/...
> '';
> ```
> 
> to
> 
> https://github.com/NixOS/nixpkgs/blob/afb035a32b18e0d128949a5f10c9fb0a304863a7/pkgs/build-support/appimage/default.nix#L25-L32

wrapGAppsHook will add the gsettings-schemas directories to XDG_DATA_DIRS via the glib setup-hook https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glib/setup-hook.sh#L2.
You've confirmed what I've said here, we don't install gsettings-schemas into their default location, so we have to use wrapGAppsHook to include the gsettings-schemas.
