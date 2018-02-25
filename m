From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_syncthing-gtk:_0.9.2.7_=E2=86=92_0.9.3?=
Date: Sun, 25 Feb 2018 22:29:24 +0000
Message-ID: <35410.c368351208@nixpkgs.nixlore.dev>
In-Reply-To: <35410@nixpkgs.nixlore.dev>
References: <35410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35410#issuecomment-368351208
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it, and got the UI freezing on startup. Sometimes it displays the "Starting Syncthing daemon" pop-up, sometimes it doesn't. Neither pop-up nor the main window responds to anything.

But that's also happening for me now with 0.9.2.7; I'm not sure when that changed, since I haven't actually needed anything synced since the last PR I tested.

Not sure if you still want the -d output since it isn't working for me either, but here it is:

```
D UIBuilder     Enabled: header_bar
D UIBuilder     Enabled: icons_in_menu
D UIBuilder     Loading glade file /nix/store/7g5y4jcc265bk6lgics0cxb3gs81y8jz-syncthing-gtk-0.9.3/share/syncthing-gtk/app.glade
D UIBuilder     Enabled conditions: set([u'icons_in_menu', u'header_bar'])
D UIBuilder     Removed 'property' by attribute: is_windows
D UIBuilder     Removed 'property' by attribute: is_windows
D UIBuilder     Allowed node icons_in_menu | old_gtk
D UIBuilder     Removed 'property' by attribute: is_windows
D UIBuilder     Allowed node !is_gnome | old_gtk
D UIBuilder     Allowed node icons_in_menu | old_gtk
D UIBuilder     Removed 'property' by attribute: old_gtk
D UIBuilder     Allowed node icons_in_menu | old_gtk
D UIBuilder     Allowed node icons_in_menu | old_gtk
D UIBuilder     Removed 'child' by attribute: traditional_header
D UIBuilder     Removed 'child' by attribute: is_windows
D UIBuilder     Allowed node icons_in_menu | old_gtk
D UIBuilder     Removed 'property' by attribute: is_windows
D UIBuilder     Removed node traditional_header
D UIBuilder     Allowed node traditional_header | icons_in_menu
I StatusIcon    Using backend StatusIconGTK3 (primary)
D Daemon        Reading syncthing config /home/cumber/.config/syncthing/config.xml
V Notifications Error notifications enabled
V Notifications File update notifications enabled
V Daemon        Set refresh interval to 1

(.syncthing-gtk-wrapped:17581): Gtk-WARNING **: Invalid icon size 24

(.syncthing-gtk-wrapped:17581): Gdk-CRITICAL **: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed
D InfoBox       alyamar state changed to Disconnected
/nix/store/98bghm0wfyh6ygvr0yg6slyl5xnnj5hs-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/module.py:176: Warning: cannot register existing type 'RsvgHandle'
  g_type = info.get_g_type()
/nix/store/98bghm0wfyh6ygvr0yg6slyl5xnnj5hs-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/module.py:176: Warning: g_once_init_leave: assertion 'result != 0' failed
  g_type = info.get_g_type()
/nix/store/98bghm0wfyh6ygvr0yg6slyl5xnnj5hs-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/module.py:210: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  type_ = g_type.pytype
/nix/store/98bghm0wfyh6ygvr0yg6slyl5xnnj5hs-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/module.py:224: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  g_type.pytype = wrapper
/nix/store/98bghm0wfyh6ygvr0yg6slyl5xnnj5hs-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/module.py:224: Warning: g_type_set_qdata: assertion 'node != NULL' failed
  g_type.pytype = wrapper
```
