From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qtile missing optional python modules
Date: Tue, 14 Aug 2018 19:57:44 +0000
Message-ID: <45039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45039
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [qtile derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/qtile/default.nix) doesn't include optional modules like python-dbus, which is necessary for widgets like the notification-daemon, according to the [official documentation](http://docs.qtile.org/en/latest/manual/install/index.html#dbus-gobject).

There are also other missing modules which are not mentioned in the documentation, the full list would be:

- `dbus`
- `xdg`
- `mpd`
- `pythonwifi`
- `iwlib`
- `dateutil`
- `keyring`

### Steps to reproduce
- Install qtile
- Start it with the parameter `-l DEBUG` (the easiest way when using sddm is opening an xterm session and starting qtile from there)
- it will log the following for every mentioned module (plus a traceback):
```
ModuleNotFoundError: No module named ' modulename'
```


I think the best would be to add those modules as optional dependencies since they are not necessary for it to work but for some of the features.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45039
