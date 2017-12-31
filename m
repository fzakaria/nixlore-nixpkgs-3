From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PapreFS aborts on unstable
Date: Sun, 31 Dec 2017 13:27:08 +0000
Message-ID: <33244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33244
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On NixOS 18.03pre (gnome-shell, gdm, pulseaudioFull) paprefs aborts.
Looks similar to #13610.
```
$ paprefs
(paprefs:12718): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(paprefs:12718): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",

(paprefs:12718): Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
Gtk-Message: Failed to load module "unity-gtk-module"
GConf Error: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
terminate called after throwing an instance of 'Gnome::Conf::Error'
[1]    12718 abort      paprefs
```
### Steps to reproduce

Install paprefs with nix-env or add it to configuration.nix;
Run it.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.8, NixOS, 18.03pre123588.ade98dc442e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre123588.ade98dc442e"`
 - channels(balsoft): `"nixpkgs-18.03pre123588.ade98dc442e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33244
