From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DBus and Xfce
Date: Mon, 30 Jan 2017 23:06:36 +0000
Message-ID: <22302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22302
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

DBus currently seems broken on Xfce -- for example, `services.gnome-keyring` doesn't work for me. Reverting 29667f639c8f88b736e8607f36eb713f8b26b6e9. fixes it; that suggests problem is that `dbus-daemon` is started not by systemd but by Xfce itself, so it misses arguments and expects its configuration in `/etc/dbus-1`. `systemctl --user status dbus` shows that the service is not started on Xfce, which confirms this theory.

EDIT: Additionally, `services.dbus.socketActivated` fixes SSH agent but then Chromium and some other applications begin to take forever to start up; `strace` shows that they get a DBus-related error from some fd.

### Steps to reproduce

1. Start Xfce;
2. Attempt to use GNOME keyring (e.g. SSH agent).

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) f66d7823ece6fa4bf99e56fa4b4cb0ab16522839

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22302
