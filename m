From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing-gtk fails to start (ValueError: Namespace Notify not available)
Date: Thu, 06 Jun 2019 01:03:15 +0000
Message-ID: <62747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62747
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Syncthing-GTK fails to launch entirely due to an issue importing a dependency. When run, the app outputs an error to the console:
```
Traceback (most recent call last):
  File "/nix/store/grwbfwsjhrihl34cfv4xfd1bz3hkjbnr-syncthing-gtk-0.9.4/bin/..syncthing-gtk-wrapped-wrapped", line 38, in <module>
    from syncthing_gtk.app import App
  File "/nix/store/grwbfwsjhrihl34cfv4xfd1bz3hkjbnr-syncthing-gtk-0.9.4/lib/python2.7/site-packages/syncthing_gtk/app.py", line 17, in <module>
    from syncthing_gtk.notifications import Notifications, HAS_DESKTOP_NOTIFY
  File "/nix/store/grwbfwsjhrihl34cfv4xfd1bz3hkjbnr-syncthing-gtk-0.9.4/lib/python2.7/site-packages/syncthing_gtk/notifications.py", line 19, in <module>
    gi.require_version('Notify', '0.7')
  File "/nix/store/b4xz3qddhvy1jw9jjavrgj5vsanhiljn-python2.7-pygobject-3.30.4/lib/python2.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Notify not available
```
### Steps to reproduce
1. Run `syncthing-gtk`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.47, NixOS, 19.03.172801.1a27474d474 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(animus): `""`
 - channels(root): `"nixos-19.03.172801.1a27474d474"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62747
