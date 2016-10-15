From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guake broken
Date: Sat, 15 Oct 2016 11:14:32 +0000
Message-ID: <19576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19576
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Guake doesn't start. I followed the instructions [here](https://nixos.org/wiki/Solve_GConf_errors_when_running_GNOME_applications) and [here](https://gist.github.com/joepie91/ce9267788fdcb37f5941be5a04fcdd0f#guake-doesnt-start-because-of-a-gconf-issue) with no effect. (Had to use `services.dbus.packages = [ pkgs.gnome3.gconf ];` instead of what was instructed.)
### Steps to reproduce

Add `guake` to system packages. Then try to run it:
```
$ guake
```
You should see the following output (and guake terminal doesn't appear):
```
(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.

(guake:2128): libglade-WARNING **: unknown attribute `swapped' for <signal>.
INFO:guake.guake_app:Logging configuration complete
/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/guake_app.py:1749: GtkWarning: gtk_box_pack: assertion 'child->parent == NULL' failed
  self.mainframe.pack_start(self.notebook, expand=True, fill=True, padding=0)
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 390, in reload_global
    key = entry.get_value().get_string()
AttributeError: 'NoneType' object has no attribute 'get_string'
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 415, in reload_accelerators
    self.load_accelerators()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 422, in load_accelerators
    key, mask = gtk.accelerator_parse(gets('reset_terminal'))
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 257, in fstyle_changed
    font = FontDescription(entry.value.get_string())
AttributeError: 'NoneType' object has no attribute 'get_string'
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 266, in fcolor_changed
    fgcolor = gtk.gdk.color_parse(entry.value.get_string())
AttributeError: 'NoneType' object has no attribute 'get_string'
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 282, in fpalette_changed
    client.get_string(KEY('/style/font/color')))
TypeError: color_parse() argument 1 must be string, not None
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 243, in allow_bold_toggled
    term.set_allow_bold(entry.value.get_bool())
AttributeError: 'NoneType' object has no attribute 'get_bool'
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 312, in bgcolor_changed
    bgcolor = gtk.gdk.color_parse(entry.value.get_string())
AttributeError: 'NoneType' object has no attribute 'get_string'
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 323, in bgimage_changed
    self.guake.set_background_image(entry.value.get_string())
AttributeError: 'NoneType' object has no attribute 'get_string'
Traceback (most recent call last):
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/gconfhandler.py", line 330, in bgtransparency_changed
    self.guake.set_background_transparency(entry.value.get_int())
AttributeError: 'NoneType' object has no attribute 'get_int'
Traceback (most recent call last):
  File "/nix/store/w9020qsqapllmfcdh2x686y8ng6n15mh-python-2.7.12/lib/python2.7/runpy.py", line 174, in _run_module_as_main
    "__main__", fname, loader, pkg_name)
  File "/nix/store/w9020qsqapllmfcdh2x686y8ng6n15mh-python-2.7.12/lib/python2.7/runpy.py", line 72, in _run_code
    exec code in run_globals
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/main.py", line 239, in <module>
    exec_main()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/main.py", line 235, in exec_main
    if not main():
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/main.py", line 151, in main
    instance = Guake()
  File "/nix/store/9s1xyfrnwk5rqsp431lmk2qlgxqn0ibj-guake-0.8.3/lib/python2.7/site-packages/guake/guake_app.py", line 339, in __init__
    keyval, mask = gtk.accelerator_parse(key)
TypeError: Gtk.accelerator_parse() argument 1 must be string, not None
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ nixos-version
17.03pre92039.adfcc2d (Gorilla)
```
- Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.4
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre92039.adfcc2d"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19576
