From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pitivi runtime error on master
Date: Sun, 29 May 2016 18:22:55 +0000
Message-ID: <15812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15812
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pitivi segfaults on startup. Well, it actually manages to show the "Welcome" window, but when clicking past that it aborts with a segfault.

```
$ PYTHONPATH= ./result/bin/pitivi 
Missing soft dependency:
- pycanberra not found on the system
    -> enables sound notifications when rendering is complete
Missing soft dependency:
- GnomeDesktop not found on the system
    -> file thumbnails provided by GNOME's thumbnailers
Missing soft dependency:
- Notify not found on the system
    -> enables visual notifications when rendering is complete
Traceback (most recent call last):
  File "/nix/store/bvxl6d2wjs8v7rcxkyicj84zawzg3yif-pitivi-0.95/lib/pitivi/python/pitivi/titleeditor.py", line 394, in tabSwitchedCb
    self._connect_signals()
  File "/nix/store/bvxl6d2wjs8v7rcxkyicj84zawzg3yif-pitivi-0.95/lib/pitivi/python/pitivi/titleeditor.py", line 326, in _connect_signals
    self.app.gui.viewer.target.connect(
AttributeError: 'NoneType' object has no attribute 'viewer'

(.pitivi-wrapped:23820): GLib-GIO-CRITICAL **: g_action_print_detailed_name: assertion 'g_action_name_is_valid (action_name)' failed

(.pitivi-wrapped:23820): Gtk-CRITICAL **: gtk_application_set_accels_for_action: assertion 'detailed_action_name != NULL' failed

(.pitivi-wrapped:23820): GLib-GIO-CRITICAL **: g_action_print_detailed_name: assertion 'g_action_name_is_valid (action_name)' failed

(.pitivi-wrapped:23820): Gtk-CRITICAL **: gtk_application_set_accels_for_action: assertion 'detailed_action_name != NULL' failed

(.pitivi-wrapped:23820): GLib-GIO-CRITICAL **: g_action_print_detailed_name: assertion 'g_action_name_is_valid (action_name)' failed

(.pitivi-wrapped:23820): Gtk-CRITICAL **: gtk_application_set_accels_for_action: assertion 'detailed_action_name != NULL' failed

(.pitivi-wrapped:23820): GLib-GIO-CRITICAL **: g_action_print_detailed_name: assertion 'g_action_name_is_valid (action_name)' failed

(.pitivi-wrapped:23820): Gtk-CRITICAL **: gtk_application_set_accels_for_action: assertion 'detailed_action_name != NULL' failed

###
### At this point the pitivi GUI is up, and the "welcome" window/dialog is shown.
### I close the dialow and the below segfault happens....
###

(.pitivi-wrapped:23820): Gtk-WARNING **: Allocating size to pitivi+viewer+TransformationBox 0x3d922f0 without calling gtk_widget_get_preferred_width/height(). How does the code know the size to allocate?
Segmentation fault
```
### Steps to reproduce

On git master (51f479465c22de490fe0e55ae6ae41cade6f771a):

```
$ nix-build -A pitivi
$ PYTHONPATH= ./result/bin/pitivi
### ... and close the "welcome" dialog to witness pitivi dying due to segfault.
```
## Technical details
- System: NixOS 16.09.git.15072e8 (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15812
