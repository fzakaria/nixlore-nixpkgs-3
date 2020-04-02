From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: fixes for xorg.conf and use xf86videodummy from xorg
Date: Thu, 02 Apr 2020 09:27:08 +0000
Message-ID: <83853.c607729891@nixpkgs.nixlore.dev>
In-Reply-To: <83853@nixpkgs.nixlore.dev>
References: <83853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83853#issuecomment-607729891
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker Having some issues with attaching remotely:
```
❯ xpra start --daemon=no --fake-xinerama=no :100

❯ DISPLAY=:100 xterm
/run/current-system/sw/bin/xterm: cannot load font "-misc-fixed-medium-r-semicondensed--13-120-75-75-c-60-iso10646-1"

❯ xpra attach --ssh=ssh ssh/nix/100
Warning: vendor 'Intel Inc.' is greylisted,
 you may want to turn off OpenGL if you encounter bugs
/Applications/Xpra.app/Contents/Resources/lib/python/xpra/platform/darwin/gui.py:110: Warning: invalid cast from 'GtkMenuBar' to 'GtkWindow'
  osxapp.set_menu_bar(mh.rebuild())

(Xpra:65556): Gtk-CRITICAL **: 02:25:34.702: gtk_window_add_accel_group: assertion 'GTK_IS_WINDOW (window)' failed
2020-04-02 02:25:34,873 Xpra GTK3 client version 3.0.8-r25889 64-bit
2020-04-02 02:25:34,894  running on Mac OS X 10.15.4
2020-04-02 02:25:36,208 GStreamer version 1.16.2 for Python 3.8.2 64-bit
2020-04-02 02:25:36,409 OpenGL_accelerate module loaded
2020-04-02 02:25:36,438 Using accelerated ArrayDatatype
2020-04-02 02:25:37,114 Warning: vendor 'Intel Inc.' is greylisted,
2020-04-02 02:25:37,114  you may want to turn off OpenGL if you encounter bugs
/Applications/Xpra.app/Contents/Resources/lib/python/numpy/ma/core.py:4466: SyntaxWarning: "is" with a literal. Did you mean "=="?
  if self.shape is ():
/Applications/Xpra.app/Contents/Resources/lib/python/xpra/client/gl/gtk3/nativegl_client_window.py:13: Warning: g_object_get_qdata: assertion 'G_IS_OBJECT (object)' failed
  return GLContext().check_support(force_enable)  #pylint: disable=not-callable
/Applications/Xpra.app/Contents/Resources/lib/python/xpra/client/gl/gtk3/nativegl_client_window.py:13: Warning: g_object_set_qdata_full: assertion 'G_IS_OBJECT (object)' failed
  return GLContext().check_support(force_enable)  #pylint: disable=not-callable
/Applications/Xpra.app/Contents/Resources/lib/python/xpra/client/gl/gtk3/nativegl_client_window.py:13: Warning: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
  return GLContext().check_support(force_enable)  #pylint: disable=not-callable
2020-04-02 02:25:37,639 OpenGL enabled with Intel Iris OpenGL Engine
2020-04-02 02:25:37,719  keyboard settings: layout=us
2020-04-02 02:25:37,721 Warning: invalid screen size 5719x6349mm
2020-04-02 02:25:37,722  using 286x179 mm
2020-04-02 02:25:37,728  desktop size is 1280x800 with 1 screen:
2020-04-02 02:25:37,728   mjlbach-macbook-pro.local (286x179 mm - DPI: 113x113) workarea: 1280x709 at 0x23
2020-04-02 02:25:37,728     monitor 2
/Applications/Xpra.app/Contents/Resources/lib/python/xpra/platform/darwin/osx_tray.py:91: Warning: invalid cast from 'GtkMenuBar' to 'GtkWindow'
  self.macapp.set_menu_bar(self.menu)

(Xpra:65556): Gtk-CRITICAL **: 02:25:37.796: gtk_window_add_accel_group: assertion 'GTK_IS_WINDOW (window)' failed
sh: xpra: command not found
  File "/nix/store/bfwh15sm53jis9jq24l7j940pqalw8zz-xpra-3.0.7/bin/.xpra-wrapped", line 2
    export PATH='/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/bin:/nix/store/bfwh15sm53jis9jq24l7j940pqalw8zz-xpra-3.0.7/bin:/nix/store/v6rdicqjk67y15s7pskn0clm4wy87asb-python3.7-numpy-1.18.1/bin:/nix/store/lp12b7x75m7r2jlar6ldvj3n9wjy6ybc-cairo-1.16.0-dev/bin:/nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/bin:/nix/store/xqjvicyyrhvlzdp3mxhajqnvcchrp867-bzip2-1.0.6.0.1-bin/bin:/nix/store/jdwp5nclvvazsw6bmdacqgx87yyw2g0b-libpng-apng-1.6.37-dev/bin:/nix/store/j3iynil6msj8dw4bx9jmpfrd78scqcqk-fontconfig-2.12.6-bin/bin:/nix/store/zw05fsy0x24nwfs60nrql59srzqzh9x6-expat-2.2.8-dev/bin:/nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/bin:/nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin:/nix/store/lqbkc0f64scaf45qkhpi93p4v1ywif6x-glib-2.62.5-bin/bin:/nix/store/56rgn6k5vc151lhxwl8ghnbbk80yghj3-glib-2.62.5/bin:/nix/store/mlsb5k999p9lr9z0hbaw3lmaja5qvcvm-gstreamer-1.16.2-dev/bin:/nix/store/4vwgrzqpnycgxpbnzpr6rnmckpgh8k2m-gst-plugins-base-1.16.2/bin:/nix/store/2zsgfrkp0hn878rnrp0azpmy76ljm2b0-linux-pam-1.3.1/bin:/nix/store/0kxg5pmiv49j3y2hbz3n69pricgpcvf5-opencv-4.1.2/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
2020-04-02 02:25:37,901 Error: failed to receive anything, not an xpra server?
2020-04-02 02:25:37,901   could also be the wrong protocol, username, password or port
2020-04-02 02:25:37,902   or the session was not found
2020-04-02 02:25:37,902 Connection lost
```
