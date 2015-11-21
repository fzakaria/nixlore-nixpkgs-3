From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package key-mon is broken
Date: Sat, 21 Nov 2015 12:46:39 +0000
Message-ID: <11183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11183
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to reproduce:

Install `key-mon`:
```
nix-env -i key-mon
```
Start it:
```
➜  ~ key-mon

** (process:9370): WARNING **: Trying to register gtype 'GMountMountFlags' as enum when in fact it is of type 'GFlags'

** (process:9370): WARNING **: Trying to register gtype 'GDriveStartFlags' as enum when in fact it is of type 'GFlags'

** (process:9370): WARNING **: Trying to register gtype 'GSocketMsgFlags' as enum when in fact it is of type 'GFlags'
Xlib.protocol.request.QueryExtension
Xlib.protocol.request.QueryExtension
/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/lazy_pixbuf_creator.py:109: GtkWarning: Cannot open pixbuf loader module file '/nix/store/9rhmfgpy8d0dj3hjgyj3j4sda18p5nz0-librsvg-2.40.9/lib/gdk-pixbuf/loaders.cache': No such file or directory

This likely means that your installation is broken.
Try running the command
  gdk-pixbuf-query-loaders > /nix/store/9rhmfgpy8d0dj3hjgyj3j4sda18p5nz0-librsvg-2.40.9/lib/gdk-pixbuf/loaders.cache
to make things work again for the time being.
  return gtk.gdk.pixbuf_new_from_file(fname)
Traceback (most recent call last):
  File "/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/bin/..key-mon-wrapped-wrapped", line 4, in <module>
    km.main()
  File "/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/key_mon.py", line 1032, in main
    keymon = KeyMon(opts)
  File "/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/key_mon.py", line 135, in __init__
    self.create_window()
  File "/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/key_mon.py", line 286, in create_window
    timeout=self.options.visible_click_timeout)
  File "/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/shaped_window.py", line 43, in __init__
    self.pixbuf = self.pixbufs.get('mouse')
  File "/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/lazy_pixbuf_creator.py", line 63, in get
    name = self.create_pixbuf(name)
  File "/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/lazy_pixbuf_creator.py", line 80, in create_pixbuf
    img = self._composite(img, self._read_from_file(operation))
  File "/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/lazy_pixbuf_creator.py", line 109, in _read_from_file
    return gtk.gdk.pixbuf_new_from_file(fname)
glib.GError: Couldn't recognize the image file format for file '/nix/store/vhsckmhsn4dipflb21jdy0yvv7sspwck-key-mon-1.17/lib/python2.7/site-packages/keymon/themes/classic/mouse-indicator.svg'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11183
