From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing openjpeg.h when building firefox on unstable small
Date: Mon, 20 Nov 2017 05:47:16 +0000
Message-ID: <31847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31847
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to ugprade to latest Nixos Unstable Small - errors out when building firefox, complaining about missing openjpeg.h
```
CC      libavcodec/diracdsp.o
  CXX      libgstmplex_la-gstmplexjob.lo
In file included from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jscompartment.h:22:0,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/Ion.h:14,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/JitAllocPolicy.h:19,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/BitSet.h:12,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/Safepoints.h:10,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/JitFrames.h:16,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/BaselineFrame.h:10,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/BaselineFrameInfo.h:12,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/BaselineFrameInfo.cpp:7,
                 from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/obj-x86_64-pc-linux-gnu/js/src/Unified_cpp_js_src10.cpp:2:
/tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/gc/Zone.h: In function 'void js::jit::ToggleBaselineProfiling(JSRuntime*, bool)':
/tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/gc/Zone.h:750:17: warning: '*((void*)& zone +32)' may be used uninitialized in this function [-Wmaybe-uninitialized]
         return *it;
                 ^~
In file included from /tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/obj-x86_64-pc-linux-gnu/js/src/Unified_cpp_js_src10.cpp:29:0:
/tmp/nix-build-firefox-unwrapped-57.0.drv-0/firefox-57.0/js/src/jit/BaselineJIT.cpp:1200:20: note: '*((void*)& zone +32)' was declared here
     for (ZonesIter zone(runtime, SkipAtoms); !zone.done(); zone.next()) {
                    ^~~~
CC      libavcodec/diractab.o
CC      libavcodec/dnxhd_parser.o
CC      libavcodec/dnxhddata.o
CC      libavcodec/dnxhddec.o
  CXX      libgstmplex_la-gstmplexoutputstream.lo
CC      libavcodec/dnxhdenc.o
  CXXLD    libgstmplex.la
CC      libavcodec/dolby_e.o
CC      libavcodec/dpcm.o
make[3]: Leaving directory '/tmp/nix-build-gst-plugins-bad-1.12.2.drv-0/gst-plugins-bad-1.12.2/ext/mplex'
make -C openjpeg
make[3]: Entering directory '/tmp/nix-build-gst-plugins-bad-1.12.2.drv-0/gst-plugins-bad-1.12.2/ext/openjpeg'
  CC       libgstopenjpeg_la-gstopenjpegdec.lo
CC      libavcodec/dpx.o
CC      libavcodec/dpx_parser.o
In file included from gstopenjpegdec.h:29:0,
                 from gstopenjpegdec.c:27:
gstopenjpeg.h:42:37: fatal error: openjpeg-2.1/openjpeg.h: No such file or directory
 #  include <openjpeg-2.1/openjpeg.h>
                                     ^
compilation terminated.
make[3]: *** [Makefile:917: libgstopenjpeg_la-gstopenjpegdec.lo] Error 1
make[3]: Leaving directory '/tmp/nix-build-gst-plugins-bad-1.12.2.drv-0/gst-plugins-bad-1.12.2/ext/openjpeg'
make[2]: *** [Makefile:1353: openjpeg] Error 2
make[2]: Leaving directory '/tmp/nix-build-gst-plugins-bad-1.12.2.drv-0/gst-plugins-bad-1.12.2/ext'
make[1]: *** [Makefile:999: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-gst-plugins-bad-1.12.2.drv-0/gst-plugins-bad-1.12.2'
make: *** [Makefile:930: all] Error 2
builder for ‘/nix/store/mp6yna85zcrcpxh5cfijvjb69zl71rnz-gst-plugins-bad-1.12.2.drv’ failed with exit code 2
building path(s) ‘/nix/store/b3midm47xg2frvfqc8nih07fqda6kkax-hplip-3.17.10’
cannot build derivation ‘/nix/store/lsz8zl7vsild4n4jlmkfdrg8sx9ixyrm-phonon-backend-gstreamer-qt4-4.9.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/76pk9385il3ljxibzk1kv8rdi94d76gs-phonon-backend-gstreamer-qt5-4.9.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/aibnbybqpg66anszch5qw21zpiqspzr8-phonon-backend-gstreamer-qt5-4.9.0.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/mmqlk64lvfhv5s3xb6zc2s19d95xz647-plasma-integration-5.11.3’
building path(s) ‘/nix/store/002nc15kbi8h3xby4arjh9i4kg2m3lga-playonlinux-4.2.12’
cannot build derivation ‘/nix/store/g70flrdrsdzkb5iidpwl142c3sca68bm-webkitgtk-2.18.3.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/if81lliavz76vz9hpx4smpp23dnsqxa2-kdelibs4support-5.40.0-dev’, ‘/nix/store/y1p6v3p5rjvsjr7045020mkd883zr21b-kdelibs4support-5.40.0’
building path(s) ‘/nix/store/1inh8cqcnpi66d1p2k74xnz5r98yq7ws-libsamplerate-0.1.9’, ‘/nix/store/d35kg8z606mmx4zkw08n6bfhrg99iq50-libsamplerate-0.1.9-dev’, ‘/nix/store/zm6g89n697iyln5x9x1gvkhz107xrryv-libsamplerate-0.1.9-bin’
cannot build derivation ‘/nix/store/dbmnq9d6m08l6z8224dv9a41i18np1h1-system-path.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/d5500lpywbr5md92dyc7v8iykdki7w0c-unit-alsa-store.service’
building path(s) ‘/nix/store/0qz2hj11cc1kdwv7mj80j7q4cdz9rb07-unit-nscd.service’
cannot build derivation ‘/nix/store/c5j7q136r5kdgy98fcgww2l051glgh0b-nixos-system-subi-18.03pre120819.aedba5c2af.drv’: 1 dependencies couldn't be built
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.12, NixOS, 18.03pre120270.2d2f5e1c4d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(hyper): `"nixos-18.03pre118346.5f8bbb96f8"`
 - channels(root): `"nixos-18.03pre120819.aedba5c2af"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31847
