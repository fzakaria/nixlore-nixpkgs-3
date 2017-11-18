From: "mikoim" <mikoim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spacefm: repeat message "mime-type application/octet-stream has no description (comment)"
Date: Sat, 18 Nov 2017 17:10:42 +0000
Message-ID: <31797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31797
X-GitHub-Login: mikoim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have occurred issue that `spacefm` display blank window and repeat the message in console, finally it crashed with SIGSEGV.

```
foo@bar ~> spacefm

(spacefm:5151): SpaceFM-WARNING **: No root settings found in /nix/store/jbk2m2b5yjlxnd977b5pagb4jmyyqm18-spacefm-1.0.5/etc/spacefm/  Setting a root editor in Preferences should remove this warning on startup.   Otherwise commands run as root may present a security risk.

(spacefm:5151): Gtk-WARNING **: Could not find the icon 'spacefm'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
spacefm: Unable to load the window icon 'spacefm' in - update_window_icon - Icon 'spacefm' not present in theme Adwaita

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'folder' for stock: Icon 'folder' not present in theme Adwaita

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'window-close' for stock: Icon 'window-close' not present in theme Adwaita

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'drive-harddisk' for stock: Icon 'drive-harddisk' not present in theme Adwaita

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'go-jump' for stock: 

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'folder' for stock: Icon 'folder' not present in theme Adwaita

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'list-add' for stock: Icon 'list-add' not present in theme Adwaita

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'go-previous' for stock: 

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'go-next' for stock: 

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'go-up' for stock: Icon 'go-up' not present in theme Adwaita

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'go-home' for stock: Icon 'go-home' not present in theme Adwaita

(spacefm:5151): Gtk-WARNING **: Error loading theme icon 'view-refresh' for stock: Icon 'view-refresh' not present in theme Adwaita

(spacefm:5151): SpaceFM-WARNING **: mime-type inode/directory has no description (comment)

(spacefm:5151): SpaceFM-WARNING **: mime-type application/octet-stream has no description (comment)

... repeat the same message ...

(spacefm:5151): SpaceFM-WARNING **: mime-type application/octet-stream has no description (comment)

(spacefm:5151): SpaceFM-WARNING **: mime-type application/octet-stream has no description (comment)
fish: “spacefm” terminated by signal SIGSEGV (Address boundary error)
```

### Steps to reproduce

1. add  ```programs.spacefm.enable = true;``` to ```/etc/nixos/configuration.nix``` 
1. ```nixos-rebuild switch```
1. just run ```spacefm```

## Technical details

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.12, NixOS, 18.03pre120398.aeff3080d0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120398.aeff3080d0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31797
