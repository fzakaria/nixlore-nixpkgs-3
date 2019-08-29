From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: gsettings executed from sway/config fails
Date: Thu, 29 Aug 2019 20:06:45 +0000
Message-ID: <67704.c526340844@nixpkgs.nixlore.dev>
In-Reply-To: <67704@nixpkgs.nixlore.dev>
References: <67704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67704#issuecomment-526340844
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is because XDG_DATA_DIRS does not include the schema directories when Sway runs the command.

Seems reasonable.

`$XDG_DATA_DIRS` differs in the terminal because `termite` uses `wrapGAppsHook` which adds a wrapper that looks like this:
```
#! /nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash -e
export GIO_EXTRA_MODULES='/nix/store/1i2824pmaclhcbddbk7r2yc7ni645x22-dconf-0.32.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/1i2824pmaclhcbddbk7r2yc7ni645x22-dconf-0.32.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GDK_PIXBUF_MODULE_FILE='/nix/store/9asda59pz0hg8bznxa64nx7n45v1szdz-librsvg-2.44.14/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
export XDG_DATA_DIRS='/nix/store/inlknqkinymvskvigpj345mfyfdvichx-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10:/nix/store/r3g9yn2cw6239szfq65q2cxw4cg35a81-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0:/nix/store/inlknqkinymvskvigpj345mfyfdvichx-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10:/nix/store/r3g9yn2cw6239szfq65q2cxw4cg35a81-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/cp5g9b8rdq48zkqjlbnc47g3kq7l54bz-termite-15/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec -a "$0" "/nix/store/cp5g9b8rdq48zkqjlbnc47g3kq7l54bz-termite-15/bin/.termite-wrapped"  "${extraFlagsArray[@]}" "$@"
```

If you use another terminal emulator you should see the unmodified `$XDG_DATA_DIRS` like Sway sees it.

We could fix this problem by doing something similar for Sway. However, I'm a bit concerned about the closure size as this affects all users, even if they're not using GTK3 applications. But since most users should have the dependencies already installed and Nix isn't very minimalistic anyway we can probably get away with it. But it might still be best to make this configurable and use conservative defaults. It might be best to split Sway into `sway` and `sway-unwrapped` (but I am open for other ideas, I didn't spend much though on it yet).
