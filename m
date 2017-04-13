From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system-config-printer: No GSettings schemas are installed on the system
Date: Thu, 13 Apr 2017 17:39:56 +0000
Message-ID: <24880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24880
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`system-config-printer` crashes, after clicking to add a `.ppd` file during new printer specification:
```
deepfire@andromedae:~$ system-config-printer
/nix/store/f7is1rsyz2mb0l0nc2q70az5qxaj3w7x-system-config-printer-1.5.7/share/system-config-printer/system-config-printer.py:36: PyGIWarning: GdkPixbuf was imported without specifying a version first. Use gi.require_version('GdkPixbuf', '2.0') before import to ensure that the right version gets loaded.
  from gi.repository import GdkPixbuf
/nix/store/f7is1rsyz2mb0l0nc2q70az5qxaj3w7x-system-config-printer-1.5.7/share/system-config-printer/system-config-printer.py:38: PyGIWarning: Gdk was imported without specifying a version first. Use gi.require_version('Gdk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gdk

** (system-config-printer.py:1472): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
/nix/store/f7is1rsyz2mb0l0nc2q70az5qxaj3w7x-system-config-printer-1.5.7/share/system-config-printer/system-config-printer.py:39: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gtk
/nix/store/f7is1rsyz2mb0l0nc2q70az5qxaj3w7x-system-config-printer-1.5.7/share/system-config-printer/jobviewer.py:28: PyGIWarning: Notify was imported without specifying a version first. Use gi.require_version('Notify', '0.7') before import to ensure that the right version gets loaded.
  from gi.repository import Notify

(system-config-printer.py:1472): Gtk-WARNING **: Error loading theme icon 'edit-find' for stock: Icon 'edit-find' not present in theme GNOME

(system-config-printer.py:1472): Gtk-WARNING **: Error loading theme icon 'edit-clear' for stock:

(system-config-printer.py:1472): Gtk-WARNING **: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/bullet-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
No ID match for device ipp://printer:631/ipp:
MFG:Generic;MDL:Printer;DES:Generic Printer;
Using drv:///cupsfilters.drv/textonly.ppd (status: 3)

(system-config-printer.py:1472): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap
```
### Steps to reproduce
- `nix-env -i system-config-printer`
- `system-config-printer`
- find a generic, network IPP printer, click to specify a .ppd file
- KABOOM

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24880
