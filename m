From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygtkglext: init at 1.1.0
Date: Mon, 25 Jun 2018 09:16:10 +0000
Message-ID: <42555.c399886317@nixpkgs.nixlore.dev>
In-Reply-To: <42555@nixpkgs.nixlore.dev>
References: <42555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42555#issuecomment-399886317
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the logs from attaching to a locally running xpra session:
```2018-06-25 09:14:18,740 Xpra gtk2 client version 2.1.3-r17247 64-bit
2018-06-25 09:14:18,740  running on Linux
2018-06-25 09:14:18,741 Warning: failed to import opencv:
2018-06-25 09:14:18,741  No module named cv2
2018-06-25 09:14:18,741  webcam forwarding is disabled
Error: cannot get X11 property 'PULSE_SERVER'
Traceback (most recent call last):
  File "/nix/store/m3vai0plam6jswcxq11981l8qyhnyln7-xpra-2.1.3/lib/python2.7/site-packages/xpra/sound/pulseaudio/pulseaudio_common_util.py", line 24, in get_x11_property
    from xpra.x11.bindings.window_bindings import X11WindowBindings
  File "xpra/x11/bindings/window_bindings.pyx", line 12, in init xpra.x11.bindings.window_bindings
  File "/nix/store/m3vai0plam6jswcxq11981l8qyhnyln7-xpra-2.1.3/lib/python2.7/site-packages/xpra/gtk_common/error.py", line 42, in <module>
    gdk = import_gdk()
  File "/nix/store/m3vai0plam6jswcxq11981l8qyhnyln7-xpra-2.1.3/lib/python2.7/site-packages/xpra/gtk_common/gobject_compat.py", line 118, in import_gdk
    return  _try_import(import_gdk3, import_gdk2)
  File "/nix/store/m3vai0plam6jswcxq11981l8qyhnyln7-xpra-2.1.3/lib/python2.7/site-packages/xpra/gtk_common/gobject_compat.py", line 38, in _try_import
    return  import_method_gtk3()
  File "/nix/store/m3vai0plam6jswcxq11981l8qyhnyln7-xpra-2.1.3/lib/python2.7/site-packages/xpra/gtk_common/gobject_compat.py", line 113, in import_gdk3
    gi.require_version('Gdk', '3.0')
  File "/nix/store/vlh89kxfdmldscnx37fhfhrlhjad4x78-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/__init__.py", line 134, in require_version
    (namespace, version))
ValueError: Namespace Gdk not available for version 3.0
 for python sys.version_info(major=2, minor=7, micro=15, releaselevel='final', serial=0)
 xpra command=['/nix/store/m3vai0plam6jswcxq11981l8qyhnyln7-xpra-2.1.3/bin/.xpra-wrapped', '_sound_query']
2018-06-25 09:14:18,915 GStreamer version 1.12.3 for Python 2.7.15 64-bit
2018-06-25 09:14:18,997 OpenGL support is missing:
2018-06-25 09:14:18,998  cannot import name gdkgl
```
I'm not sure what it falls back to without OpenGL support, but that message seemed scary enough that it was worth looking into what provides `gdkgl`.
