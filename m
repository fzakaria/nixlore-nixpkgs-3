From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Enhance_Firefox=E2=80=99_Plasma_integration_with_file_open/save?= =?utf-8?q?_dialogs?=
Date: Sat, 05 Jan 2019 17:36:36 +0000
Message-ID: <53454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53454
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It is possible to use Plasma’s native file dialogues in Firefox 64 to open or save a file. Currently this feature is not working in NixOS, and it seems to me some small changes would need to be made to derivation in order to enable it.

I propose we include this option together with `plasma-browser-integration` as a Firefox option in NixOS (see also: https://github.com/NixOS/nixpkgs/issues/51020).

### Steps to reproduce

I followed the explanation on how to enable this feature as it was published on [KDE’s Planet](https://pointieststick.com/2018/12/16/this-week-in-usability-productivity-part-49/):

1. install Firefox (64 is current stable)
1. install `xdg-desktop-portal-kde`
1. run `GTK_USE_PORTAL=1 firefox` from a terminal emulator

But it produces the following error:
```
(firefox:2594): Gtk-WARNING **: 18:19:30.997: Theme parsing error: <data>:1:34: Expected ')' in color definition

(firefox:2594): Gtk-WARNING **: 18:19:30.997: Theme parsing error: <data>:1:77: Expected ')' in color definition

(firefox:2594): Gtk-WARNING **: 18:19:34.026: Can't open portal file chooser: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files

(/nix/store/hii22m1qbp4x5qsya5x5l04mnxln9s31-firefox-release-bin-unwrapped-64.0/usr/lib/firefox-bin-64.0/firefox-bin:2748): dconf-WARNING **: 18:19:34.253: Unable to open /run/opengl-driver/share/dconf/profile/user: Permission denied

(firefox:2594): Gtk-WARNING **: 18:19:49.681: Can't open portal file chooser: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1834.9d608a6f592 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1834.9d608a6f592"`
 - channels(hook): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53454
