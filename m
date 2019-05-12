From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.1.1 -> 1.1.3
Date: Sun, 12 May 2019 06:43:02 +0000
Message-ID: <61314.c491569607@nixpkgs.nixlore.dev>
In-Reply-To: <61314@nixpkgs.nixlore.dev>
References: <61314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61314#issuecomment-491569607
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with nix-review, syncthing runs, but syncthing-gtk throws:
```
[nix-shell:~/.cache/nix-review/pr-61314-1]$ syncthing-gtk 
Traceback (most recent call last):
  File "/nix/store/czb6i7j5bv0602djxz478yqbbh0h9kcq-syncthing-gtk-0.9.4/bin/..syncthing-gtk-wrapped-wrapped", line 38, in <module>
    from syncthing_gtk.app import App
  File "/nix/store/czb6i7j5bv0602djxz478yqbbh0h9kcq-syncthing-gtk-0.9.4/lib/python2.7/site-packages/syncthing_gtk/app.py", line 9, in <module>
    from gi.repository import Gtk, Gio, Gdk, GLib, GdkPixbuf
  File "/nix/store/fdb5b6s3ns0mc9m843qpjg4j9l7d785i-python2.7-pygobject-3.32.1/lib/python2.7/site-packages/gi/importer.py", line 140, in load_module
    raise ImportError(e)
ImportError: Typelib file for namespace 'Pango', version '1.0' not found
```
