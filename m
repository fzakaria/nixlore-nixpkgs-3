From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: peek fails when rendering GIF
Date: Wed, 27 Mar 2019 11:42:20 +0000
Message-ID: <58433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58433
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After recording a gif using peek it aborts whilst trying to save the gif.

```[matt@nixos:~/ghc]$ peek
Using screen recorder backend ffmpeg

(peek:4697): Gtk-WARNING **: 11:39:02.531: Could not find the icon 'media-record-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases

(peek:4697): dconf-WARNING **: 11:39:32.999: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.044: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.071: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.091: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.111: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.131: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.147: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.167: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.183: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.200: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.217: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(peek:4697): dconf-WARNING **: 11:39:33.233: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
realloc(): invalid old size
Aborted
```


### Steps to reproduce

Record a GIF using peek and and try to save it.

## Technical details

```
# - system: `"x86_64-linux"`
 - host os: `Linux 4.19.19, NixOS, 19.09.git.da1a2b1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/home/matt/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58433
