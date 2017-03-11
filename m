From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [17.03] DBus activation fails for user installed packages
Date: Sat, 11 Mar 2017 23:32:50 +0000
Message-ID: <23770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23770
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just tried updating my laptop from 16.09 to 17.03-beta and ran into the following issue when starting gnome-terminal:
```
$ gnome-terminal

** (gnome-terminal:4652): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Error creating terminal: The name org.gnome.Terminal was not provided by any .service file
```
I have gnome-terminal installed in my user profile and `~/.nix-profile/share/dbus-1/services/org.gnome.Terminal.service` exists.

I believe I have managed to narrow my problem to the removal of `<standard_session_servicedirs/>` from the DBus session configuration file, see #22864. Adding this XML tag back to the file made gnome-terminal start up fine.

### Steps to reproduce

As a user install and run gnome-terminal. Presumably a similar error will occur for any program relying on DBus activation.
```
$ nix-env -f '<nixpkgs>' -iA gnome3.gnome_terminal
…
$ gnome-terminal 

** (gnome-terminal:5357): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Error creating terminal: The name org.gnome.Terminal was not provided by any .service files
```
## Technical details

* System: 17.03beta320.ade5837 (Gorilla)
* Nix version: nix-env (Nix) 1.11.7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23770
