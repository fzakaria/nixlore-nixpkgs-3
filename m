From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plank don't start in GNOME 3
Date: Sun, 21 Apr 2019 18:59:42 +0000
Message-ID: <59977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59977
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After the upgrade from NixOS 18.09 to 19.03, plank only shows an error and exits.

```
[davidak@X230:~]$ plank -v
[INFO 20:40:31.900345] [AbstractMain:229] Plank version: 0.11.4
[INFO 20:40:31.900454] [AbstractMain:230] Kernel version: 4.19.36
[INFO 20:40:31.900519] [AbstractMain:231] GLib version: 2.58.2 (2.58.2)
[INFO 20:40:31.900587] [AbstractMain:234] GTK+ version: 3.24.5 (3.24.5)
[INFO 20:40:31.900644] [AbstractMain:237] Wnck version: 3.30.0
[INFO 20:40:31.900701] [AbstractMain:238] Cairo version: 1.16.0
[INFO 20:40:31.900752] [AbstractMain:239] Pango version: 1.42.4
[INFO 20:40:31.900799] [AbstractMain:241] + Cairo/Gtk+ HiDPI support enabled
[INFO 20:40:31.900854] [AbstractMain:244] + Dynamic Quicklists support enabled
[INFO 20:40:31.900909] [AbstractMain:247] + XInput Barriers support enabled
[WARN 20:40:31.900994] [Environment:161] XDG_SESSION_CLASS not set in this environment!
[CRITICAL 20:40:31.901091] [AbstractMain:257] Only X11 environments are supported.
```

Reason: GNOME uses Wayland by default now.

```
[davidak@X230:~]$ loginctl
SESSION  UID USER    SEAT  TTY 
      2 1000 davidak seat0 tty2

1 sessions listed.

[davidak@X230:~]$ loginctl show-session 2 -p Type
Type=wayland
```

This is a problem upstream has to fix. There is a bugreport from 2016, but no one seem to work on it. https://bugs.launchpad.net/plank/+bug/1632841

### Steps to reproduce

I have plank and bamf added in my config.

https://github.com/davidak/nixos-config/blob/aa887b50cf601b3ee1bbafc02f92c9f5a7ccc7ae/services/elementary.nix

Then i try to start plank.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172311.454eea84a75 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.172311.454eea84a75, nixos-hardware, nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59977
