From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway: gsettings executed from sway/config fails
Date: Thu, 29 Aug 2019 15:46:13 +0000
Message-ID: <67704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67704
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If one tries to use the Sway wiki's suggested fix for GTK3 app graphical configuration, they will find themselves failing in NixOS. I think I've tracked down why.

Background:
1. GTK3 doesn't respect ~/.config/gtk-3.0/settings.ini, for certain settings, under Wayland.
2. Sway recommends a script that calls `gsettings set` with values from `settings.init` to ensure the values in the dconf backend reflect the same values in the text file:
   * https://github.com/swaywm/sway/wiki/GTK-3-settings-on-Wayland

Executing the script manually, from a terminal under Sway, works as expected. When run from a command in `~/.config/sway/config` as `exec_always`, it fails. I think this is because XDG_DATA_DIRS does not include the schema directories when Sway runs the command.

This is XDG_DATA_DIRS from a terminal under Sway:
```
/nix/store/7kdr875bhq5sgnh7x7xkkbbdq0a3qixv-termite-15/share:/nix/store/9v6jxyn1v2ncj4dnw317ibivzp8lkvzv-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10:/nix/store/7066ihqk8zlcd77ccb50m445v6dsxkz7-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0:/nix/store/9v6jxyn1v2ncj4dnw317ibivzp8lkvzv-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10:/nix/store/7066ihqk8zlcd77ccb50m445v6dsxkz7-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0:/home/cole/.nix-profile/share:/etc/profiles/per-user/cole/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```

But this is it when Sway executes it:
```
/home/cole/.nix-profile/share:/etc/profiles/per-user/cole/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```

Additionally, if I try to do this from inside the script, it prints "no schemas installed" when run by sway:
```
echo "$(GSETTINGS_BACKEND=dconf gsettings get org.gnome.desktop.interface cursor-theme 2>&1)" >> ~/log
```

Upstream issue: https://github.com/swaywm/sway/issues/4323 (sorta, the issue describe by OP seems somewhat different)

cc: @gnidorah @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67704
