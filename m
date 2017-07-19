From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DBus activation still fails for user installed packages
Date: Wed, 19 Jul 2017 00:55:33 +0000
Message-ID: <27481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27481
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been trying to test the chrome-gnome-shell native host connector on NixOS 17.03 (see #24283) and I'm finding that my DBus session bus can't find services that are installed in `~/.nix-profile/share`.

Superficially this seems like issue #23770, but my `/etc/dbus-1/session.conf` does include `<standard_session_servicedirs/>` so I believe I have the fix for that issue already.

### Steps to reproduce

Use `nix-env -i` to install any package where the output includes a `share/dbus-1/services` directory under `~/.nix-profile`. I expected the installed service to appear in the list from this command:
```
dbus-send --session --print-reply --dest=org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus.ListActivatableNames
```
I also expected a command like this to return a successful response (either that it started the service or that the service was already running):
```
dbus-send --session --print-reply --dest=org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus.StartServiceByName string:org.gnome.ChromeGnomeShell uint32:0
```
Instead I get messages like:
```
Error org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.ChromeGnomeShell was not provided by any .service files
```
My user session instance of `dbus-daemon` had PID 1243, so I took a look at `/proc/1243/environ`, and I don't see `XDG_DATA_DIRS` there. So I'm wondering if perhaps `<standard_session_servicedirs/>` is not having any effect because my user environment hasn't been fully set up before my gdm3 session starts `dbus-daemon`? I'm just using the stock session set up by `nixos/modules/services/x11/display-managers/default.nix`.

## Technical details

* System: NixOS 17.03.1506.b6f05ca54d (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 17.03.1556.4d1e1d07f9
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27481
