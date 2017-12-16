From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanagerapplet doesn't find icons as user package
Date: Sat, 16 Dec 2017 00:24:11 +0000
Message-ID: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have installed `networkmanagerapplet` as user package, but I get errors like these and an red error icon in my tray bar:
```
(nm-applet:1517): Gtk-WARNING **: Could not find the icon 'nm-signal-75'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases

(nm-applet:1517): nm-applet-WARNING **: failed to load icon "nm-signal-75": Icon 'nm-signal-75' not present in theme Adwaita

(nm-applet:1517): nm-applet-WARNING **: failed to load icon "nm-signal-50": Icon 'nm-signal-50' not present in theme Adwaita

(nm-applet:1517): nm-applet-WARNING **: failed to load icon "nm-secure-lock": Icon 'nm-secure-lock' not present in theme Adwaita

(nm-applet:1517): nm-applet-WARNING **: failed to load icon "nm-signal-25": Icon 'nm-signal-25' not present in theme Adwaita
```

When installed globally via `environment.systemPackages` everything is fine.

The difference doesn't make sense to me, because all icons are linked, e.g.:
```
$> ll /etc/per-user-pkgs/tobias/share/icons/hicolor/22x22/apps/nm-signal-*
lrwxrwxrwx 1 root root 120 Jan  1  1970 /etc/per-user-pkgs/tobias/share/icons/hicolor/22x22/apps/nm-signal-00.png -> /nix/store/2mbyli3izyrk55c0nc0phssk0gg4qd6s-network-manager-applet-1.4.6/share/icons/hicolor/22x22/apps/nm-signal-00.png
lrwxrwxrwx 1 root root 120 Jan  1  1970 /etc/per-user-pkgs/tobias/share/icons/hicolor/22x22/apps/nm-signal-25.png -> /nix/store/2mbyli3izyrk55c0nc0phssk0gg4qd6s-network-manager-applet-1.4.6/share/icons/hicolor/22x22/apps/nm-signal-25.png
lrwxrwxrwx 1 root root 120 Jan  1  1970 /etc/per-user-pkgs/tobias/share/icons/hicolor/22x22/apps/nm-signal-50.png -> /nix/store/2mbyli3izyrk55c0nc0phssk0gg4qd6s-network-manager-applet-1.4.6/share/icons/hicolor/22x22/apps/nm-signal-50.png
lrwxrwxrwx 1 root root 120 Jan  1  1970 /etc/per-user-pkgs/tobias/share/icons/hicolor/22x22/apps/nm-signal-75.png -> /nix/store/2mbyli3izyrk55c0nc0phssk0gg4qd6s-network-manager-applet-1.4.6/share/icons/hicolor/22x22/apps/nm-signal-75.png
lrwxrwxrwx 1 root root 121 Jan  1  1970 /etc/per-user-pkgs/tobias/share/icons/hicolor/22x22/apps/nm-signal-100.png -> /nix/store/2mbyli3izyrk55c0nc0phssk0gg4qd6s-network-manager-applet-1.4.6/share/icons/hicolor/22x22/apps/nm-signal-100.png
```


### Steps to reproduce

```nix
{ pkgs, ...}:
{
  users.users.tobias.packages = with pkgs; [ networkmanagerapplet ];
}
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.68, NixOS, 17.09.2378.af7e47921c4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2378.af7e47921c4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32730
