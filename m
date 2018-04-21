From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtmultimedia broken on darwin by gstreamer update
Date: Sat, 21 Apr 2018 09:56:43 +0000
Message-ID: <39289.c383282318@nixpkgs.nixlore.dev>
In-Reply-To: <39289@nixpkgs.nixlore.dev>
References: <39289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39289#issuecomment-383282318
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr I'm not sure if that will be enough, the gst plugin builds look pretty broken with meson.

https://github.com/LnL7/nixpkgs/commits/darwin-gstreamer
```
In file included from ../gst-libs/gst/gl/gstglcontext.c:60:
../gst-libs/gst/gl/x11/gstglcontext_glx.h:26:10: fatal error: 'GL/glx.h' file not found
#include <GL/glx.h>
         ^~~~~~~~~~
49 warnings and 1 error generated.
[203/618] Generating GstSdp-1.0.typelib with a custom command.
[204/618] Compiling C object 'gst-libs/gst/gl/gstgl-1.0@sha/gstglsl.c.o'.
In file included from ../gst-libs/gst/gl/gstglsl.c:28:
In file included from ../gst-libs/gst/gl/gstglsl_private.h:25:
In file included from ../gst-libs/gst/gl/gstglfuncs.h:59:
...
[205/618] Generating GstRtsp-1.0.gir with a custom command.
Package gstreamer-sdp-1.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gstreamer-sdp-1.0.pc'
to the PKG_CONFIG_PATH environment variable
No package 'gstreamer-sdp-1.0' found
g-ir-scanner: link: clang -o /private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/tmp-introspect43lSKQ/GstRtsp-1.0 /private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/tmp-introspect43lSKQ/GstRtsp-1.0.o -L. -Wl,-rpath,. -lgstrtsp-1.0 -lgstreamer-1.0 -lgobject-2.0 -lglib-2.0 -lgio-2.0 -lm -lgstsdp-1.0 -lgstbase-1.0 -lorc-0.4 -lgstrtp-1.0 -lgstaudio-1.0 -lgsttag-1.0 -L/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/rtsp -Wl,-rpath,/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/rtsp -L/nix/store/7cb7305cliycr62pkcc8yzpjl50jncad-glib-2.56.0/lib -Wl,-rpath,/nix/store/7cb7305cliycr62pkcc8yzpjl50jncad-glib-2.56.0/lib -L/nix/store/v2q9hs1l47904p44xqv5fhii7rzpnxy5-gstreamer-1.14.0/lib -Wl,-rpath,/nix/store/v2q9hs1l47904p44xqv5fhii7rzpnxy5-gstreamer-1.14.0/lib -L/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/sdp -Wl,-rpath,/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/sdp -L/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/rtp -Wl,-rpath,/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/rtp -L/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/audio -Wl,-rpath,/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/audio -L/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/tag -Wl,-rpath,/private/tmp/nix-build-gst-plugins-base-1.14.0.drv-0/gst-plugins-base-1.14.0/build/gst-libs/gst/tag -L/nix/store/64zw9v6zankf1c9glhzhsgp4cr5gnnk5-orc-0.4.28/lib -Wl,-rpath,/nix/store/64zw9v6zankf1c9glhzhsgp4cr5gnnk5-orc-0.4.28/lib -L/nix/store/7cb7305cliycr62pkcc8yzpjl50jncad-glib-2.56.0/lib -lgio-2.0 -lgobject-2.0 -lgmodule-2.0 -lglib-2.0
```
