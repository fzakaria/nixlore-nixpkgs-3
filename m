From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IBus: cannot change preferences for input methods
Date: Thu, 15 Dec 2016 14:30:33 +0000
Message-ID: <21180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21180
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to change the preferences for any specific IBus input method via `ibus-setup`, the change is not saved and has no effect. Here is a sample stdout reading, with my comments (beginning with `###`) added.
```
$ ibus-setup

** (ibus-setup:5519): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
### Navigate to Input Method, select Japanese - Anthy, click Preferences
** (ibus-setup-anthy:5525): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Gtk-Message: GtkDialog mapped without a transient parent. This is discouraged.

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook

(ibus-setup-anthy:5525): Gtk-CRITICAL **: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook
### Anthy preferences open; change a setting (Convert spaces with the one column width) and click Apply
(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys

(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys
### Close both windows, with no further errors
```
It seems that the important line is this, probably repeated for each setting the IM has:
```
(ibus-setup-anthy:5525): IBUS-WARNING **: org.freedesktop.IBus.Config.SetValue: GDBus.Error:org.gtk.GDBus.UnmappedGError.Quark._dconf_5ferror.Code2: The operation attempted to modify one or more non-writable keys
```
Something to note is that regular IBus preferences (for example, selecting the active input methods) work perfectly well.

### Steps to reproduce
1. Run `ibus-setup`, or right click on the IBus icon and click Preferences.
2. Go to the Input Method tab, select an input method (tested ibus-anthy and ibus-table), and click Preferences.
3. Change a preference and click Apply.
4. Close the input method's Preferences dialog and open it again. Note that the changed value is back to its default.

## Technical details

* System: `17.03.git.5852716 (Gorilla)` (recent unstable with an unrelated difference; see [here](https://github.com/laMudri/nixpkgs/tree/xkb-fix))
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"17.03.git.5852716eed"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21180
