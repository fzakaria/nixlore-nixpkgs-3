From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing-gtk cannot start: "ImportError: cannot import name Gtk"
Date: Fri, 06 Jan 2017 15:32:03 +0000
Message-ID: <21717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21717
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After successfully setting up syncthing, I installed syncthing-gtk (python27Packages.syncthing-gtk). It installed without errors, but it won't start when I try to run it.

### Steps to reproduce
 - Install python27Packages.syncthing-gtk
 - Run `syncthing-gtk`

The full traceback I saw was:

    Traceback (most recent call last):
      File "/nix/store/gx1g39b3ifp5v2cjxs812klx37n04six-python2.7-syncthing-gtk-0.6.3/bin/.syncthing-gtk-wrapped", line 15, in <module>
        from syncthing_gtk.tools import init_logging
      File "/nix/store/gx1g39b3ifp5v2cjxs812klx37n04six-python2.7-syncthing-gtk-0.6.3/lib/python2.7/site-packages/syncthing_gtk/__init__.py", line 13, in <module>
        from uibuilder                      import UIBuilder
      File "/nix/store/gx1g39b3ifp5v2cjxs812klx37n04six-python2.7-syncthing-gtk-0.6.3/lib/python2.7/site-packages/syncthing_gtk/uibuilder.py", line 16, in <module>
        from gi.repository import Gtk
    ImportError: cannot import name Gtk

## Technical details

* System: NixOS 16.09.1437.4e7f235 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1437.4e7f235

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21717
