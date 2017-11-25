From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_syncthing-gtk:_0.9.2.3_=E2=86=92_0.9.2.7?=
Date: Sat, 25 Nov 2017 11:34:08 +0000
Message-ID: <32016.c346935153@nixpkgs.nixlore.dev>
In-Reply-To: <32016@nixpkgs.nixlore.dev>
References: <32016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32016#issuecomment-346935153
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also syncthing is started on my machine, syncthing-gtk freezes as in the screenshot 
https://dl.thalheim.io/gFnXsN-MjNYWWdmSELIjXw/2017-11-25.vkuux.png

```
(.syncthing-gtk-wrapped:8655): GLib-GIO-CRITICAL **: g_dbus_proxy_new_sync: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
I StatusIcon    Using backend StatusIconGTK3 (primary)
(.syncthing-gtk-wrapped:8655): Gtk-WARNING **: Invalid icon size 24
(.syncthing-gtk-wrapped:8655): Gdk-CRITICAL **: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed
E Daemon        g-io-error-quark: Could not connect to 127.0.0.1: Connection refused (39)
Traceback (most recent call last):
  File "/nix/store/m8r32mfxj7xp5k365zk3prjz1fj95i2c-syncthing-gtk-0.9.2.7/lib/python2.7/site-packages/syncthing_gtk/daemon.py", line 413, in _rest_connected
    con = sc.connect_to_service_finish(results)
Error: g-io-error-quark: Could not connect to 127.0.0.1: Connection refused (39)
E Daemon        g-io-error-quark: Could not connect to 127.0.0.1: Connection refused (39)
Traceback (most recent call last):
  File "/nix/store/m8r32mfxj7xp5k365zk3prjz1fj95i2c-syncthing-gtk-0.9.2.7/lib/python2.7/site-packages/syncthing_gtk/daemon.py", line 413, in _rest_connected
    con = sc.connect_to_service_finish(results)
Error: g-io-error-quark: Could not connect to 127.0.0.1: Connection refused (39)
E Daemon        g-io-error-quark: Could not connect to 127.0.0.1: Connection refused (39)
Traceback (most recent call last):
  File "/nix/store/m8r32mfxj7xp5k365zk3prjz1fj95i2c-syncthing-gtk-0.9.2.7/lib/python2.7/site-packages/syncthing_gtk/daemon.py", line 413, in _rest_connected
    con = sc.connect_to_service_finish(results)
Error: g-io-error-quark: Could not connect to 127.0.0.1: Connection refused (39)
/nix/store/8j8fm38dndhiwillqqr0rahavhdclsjl-python2.7-pygobject-3.24.1/lib/python2.7/site-packages/gi/module.py:178: Warning: cannot register existing type 'RsvgHandle'
  g_type = info.get_g_type()
/nix/store/8j8fm38dndhiwillqqr0rahavhdclsjl-python2.7-pygobject-3.24.1/lib/python2.7/site-packages/gi/module.py:178: Warning: g_once_init_leave: assertion 'result != 0' failed
  g_type = info.get_g_type()
/nix/store/8j8fm38dndhiwillqqr0rahavhdclsjl-python2.7-pygobject-3.24.1/lib/python2.7/site-packages/gi/module.py:212: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  type_ = g_type.pytype
/nix/store/8j8fm38dndhiwillqqr0rahavhdclsjl-python2.7-pygobject-3.24.1/lib/python2.7/site-packages/gi/module.py:226: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  g_type.pytype = wrapper
/nix/store/8j8fm38dndhiwillqqr0rahavhdclsjl-python2.7-pygobject-3.24.1/lib/python2.7/site-packages/gi/module.py:226: Warning: g_type_set_qdata: assertion 'node != NULL' failed
  g_type.pytype = wrapper
```

Do I need to share a folder to sync first?
