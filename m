From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redshift-gtk: Can't find GTK
Date: Sun, 27 Sep 2015 17:09:47 +0000
Message-ID: <10097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10097
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ redshift-gtk
ERROR:root:Could not find any typelib for Gtk
Traceback (most recent call last):
  File "/nix/store/cv83zk3zndq3271mwyph52xyfq5m84ws-redshift-1.10/bin/.redshift-gtk-wrapped", line 26, in <module>
    from redshift_gtk.statusicon import run
  File "/nix/store/cv83zk3zndq3271mwyph52xyfq5m84ws-redshift-1.10/lib/python3.4/site-packages/redshift_gtk/statusicon.py", line 32, in <module>
    from gi.repository import Gtk, GLib, GObject
ImportError: cannot import name 'Gtk'
```
This happens on release-15.09 and master, and whether I run result/bin/redshift-gtk or install it in a user environment or system-wide.  I tried a few things (e.g. adding gtk3 to buildInputs) but I don't know Python and GTK+ well enough to fix this.  The daemon works fine.  What am I missing :)?  CC @mornfall, @nckx.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10097
