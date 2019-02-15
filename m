From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gparted unable to locate theme engine adwaita
Date: Fri, 15 Feb 2019 09:04:30 +0000
Message-ID: <55811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55811
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

What do I install to get the KDE environment to supply theme data to a GTK app? Ideally would like the GTK app to inherit KDE theme and settings.
```
[root@nixos:/drives]# gparted
Unit tmp.mount does not exist, proceeding anyway.

(gpartedbin:6329): Gtk-WARNING **: 03:01:51.602: Unable to locate theme engine in module_path: "adwaita",

(gpartedbin:6329): Gtk-WARNING **: 03:01:51.605: Unable to locate theme engine in module_path: "adwaita",
======================
libparted : 3.2
======================

** (gpartedbin:6329): WARNING **: 03:02:04.998: Invalid borders specified for theme pixmap:
        /run/current-system/sw/share/themes/Breeze/gtk-2.0/../assets/line-h.png,
borders don't fit within the image
```

## Technical details

```
[root@nixos:/drives]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.97, NixOS, 18.09.2108.8008d0bbc69 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2108.8008d0bbc69"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55811
