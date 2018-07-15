From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.totem can't parallel-build
Date: Sun, 15 Jul 2018 09:04:54 +0000
Message-ID: <43518.c405077584@nixpkgs.nixlore.dev>
In-Reply-To: <43518@nixpkgs.nixlore.dev>
References: <43518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43518#issuecomment-405077584
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is different sometimes, and I was unable to find the exact error, but here is a sample:

Build Log
```
$ git checkout e8ec91bb5954dcb2a915c86821b5f6421f4d36d7 >&/dev/null
$ nix-build -A gnome3.totem --check
checking outputs of '/nix/store/v6hk93bsql8xf8c00y0aqk1lbvxb3g53-totem-3.26.1.drv'...
unpacking sources
unpacking source archive /nix/store/hxgjb2wq7xn2s0djar1nb1s2sb7nwjgk-totem-3.26.1.tar.xz
source root is totem-3.26.1
setting SOURCE_DATE_EPOCH to timestamp 1529061895 of file totem-3.26.1/subprojects/libgd/test-tagged-entry.c
patching sources
patching script interpreter paths in .
./meson_compile_python.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/
bin/python3"
./data/thumbnailer.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
./data/mime-type-imports.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
./data/desktop.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
./data/uri-scheme-include.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
./data/mime-type-include.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
./meson_post_install.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bi
n/python3"
configuring
meson flags: --buildtype=release         --libdir=/nix/store/19w46wc23m0pczj7056q57y1n169hnbm-totem-3.26.1/lib --libexecdir=/nix/store/19w46wc23m0p
czj7056q57y1n169hnbm-totem-3.26.1/libexec         --bindir=/nix/store/19w46wc23m0pczj7056q57y1n169hnbm-totem-3.26.1/bin --sbindir=/nix/store/19w46w
c23m0pczj7056q57y1n169hnbm-totem-3.26.1/sbin         --includedir=/nix/store/19w46wc23m0pczj7056q57y1n169hnbm-totem-3.26.1/include         --mandir
=/nix/store/19w46wc23m0pczj7056q57y1n169hnbm-totem-3.26.1/share/man --infodir=/nix/store/19w46wc23m0pczj7056q57y1n169hnbm-totem-3.26.1/share/info
       --localedir=/nix/store/19w46wc23m0pczj7056q57y1n169hnbm-totem-3.26.1/share/locale         --prefix=/nix/store/19w46wc23m0pczj7056q57y1n169hn
bm-totem-3.26.1 -Dwith-nautilusdir=lib/nautilus/extensions-3.0
The Meson build system
Version: 0.46.1
Source dir: /tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1
Build dir: /tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/build
Build type: native build
Project name: totem
Native C compiler: /nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/cc (gcc 7.3.0 "gcc (GCC) 7.3.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Found pkg-config: /nix/store/f3bskwdag22502bvm6nfwkmg995jdiwb-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Native dependency glib-2.0 found: YES 2.56.0
Native dependency gobject-2.0 found: YES 2.56.0
Native dependency gio-2.0 found: YES 2.56.0
Native dependency gtk+-3.0 found: YES 3.22.30
Native dependency gdk-x11-3.0 found: YES 3.22.30
Native dependency gstreamer-1.0 found: YES 1.14.0
Native dependency gstreamer-tag-1.0 found: YES 1.14.0
Native dependency gstreamer-video-1.0 found: YES 1.14.0
Native dependency libpeas-1.0 found: YES 1.22.0
Native dependency libpeas-gtk-1.0 found: YES 1.22.0
Native dependency totem-plparser found: YES 3.26.1
Native dependency clutter-gtk-1.0 found: YES 1.8.4
Library m found: YES

|
|Executing subproject libgd.
|
|WARNING: In subproject libgd: Unknown command line options: "libgd:with-view-common"
|This will become a hard error in a future Meson release.
|Project name: libgd
|Native C compiler: /nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/cc (gcc 7.3.0 "gcc (GCC) 7.3.0")
|Library m found: YES
|Build targets in project: 1
|
|Subproject libgd finished.
Native dependency gobject-introspection-1.0 found: YES 1.56.0
Native dependency gstreamer-pbutils-1.0 found: YES 1.14.0
Native dependency pygobject-3.0 found: YES 3.26.1
Program pylint-3 found: NO
Program pylint3 found: NO
Program pylint found: NO
Program meson_compile_python.py found: YES (/tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/meson_compile_python.py)
Native Vala compiler: valac (valac 0.40.6)
Native dependency libnautilus-extension found: YES 3.28.1
Message: installing nautilus plugin in lib/nautilus/extensions-3.0
Configuring config.h using configuration
Program intltool-merge found: YES (/nix/store/3v6q9flpc351f7bb505lb44ig0sy2kns-intltool-0.51.0/bin/intltool-merge)
Program desktop.sh found: YES (/tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/data/desktop.sh)
Program thumbnailer.sh found: YES (/tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/data/thumbnailer.sh)
Program mime-type-include.sh found: YES (/tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/data/mime-type-include.sh)
Program mime-type-imports.sh found: YES (/tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/data/mime-type-imports.sh)
Program uri-scheme-include.sh found: YES (/tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/data/uri-scheme-include.sh)
Program pod2man found: YES (/nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3/bin/pod2man)
Configuring org.gnome.Totem.desktop.in using configuration
Configuring org.gnome.Totem.service using configuration
Configuring totem.thumbnailer using configuration
Configuring org.gnome.totem.gschema.xml using configuration
Native dependency gdk-pixbuf-2.0 found: YES 2.36.12
Program gst-inspect-1.0 found: YES (/nix/store/z85j7swjga4jfpi2ml88qh8yry27wrq7-gstreamer-1.14.0-dev/bin/gst-inspect-1.0)
Native dependency gstreamer-base-1.0 found: YES 1.14.0
Native dependency gstreamer-plugins-base-1.0 found: YES 1.14.0
Native dependency gstreamer-audio-1.0 found: YES 1.14.0
Native dependency clutter-1.0 found: YES 1.26.2
Native dependency clutter-gst-3.0 found: YES 3.0.26
Native dependency cairo found: YES 1.15.12
Native dependency gsettings-desktop-schemas found: YES 3.28.0
Native dependency gmodule-2.0 found: YES 2.56.0
Native dependency grilo-0.3 found: YES 0.3.4
Native dependency grilo-pls-0.3 found: YES 0.3.4
Native dependency gnome-desktop-3.0 found: YES 3.28.2
Native dependency glib-2.0 found: YES 2.56.0
Native dependency gdk-3.0 found: YES 3.22.30
Dependency gdk-3.0 found: YES (cached)
Native dependency gthread-2.0 found: YES 2.56.0
Native dependency gobject-introspection-1.0 found: YES 1.56.0
Dependency lirc found: NO
Message: you need lirc_client installed for the lirc plugin
Native dependency libxml-2.0 found: YES 2.9.8
Native dependency gtk+-x11-3.0 found: YES 3.22.30
Dependency zeitgeist-2.0 found: NO
Message: you need zeitgeist-2.0 >= 0.9.12 to use the zeitgeist-dp plugin
Compiler for C supports arguments -Wno-error=format-nonliteral -Werror=format-nonliteral: YES
Compiler for C supports arguments -Wno-format-nonliteral -Wformat-nonliteral: YES
Configuring org.gnome.totem.plugins.opensubtitles.gschema.xml using configuration
Configuring org.gnome.totem.plugins.pythonconsole.gschema.xml using configuration
Native dependency cogl-pango-1.0 found: YES 1.22.2
Program meson_post_install.py found: YES (/tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/meson_post_install.py)
Message: Totem was configured with the following options:
Message: ** Using the GStreamer-1.0 backend
Message: ** Easy codec installation support enabled
Message: ** Python plugin support enabled
Message: ** Vala plugin support enabled
Message: ** apple-trailers plugin enabled
Message: ** autoload-subtitles plugin enabled
Message: ** brasero-disc-recorder plugin enabled
Message: ** dbusservice plugin enabled
Message: ** gromit plugin enabled
Message: ** im-status plugin enabled
Message:    lirc plugin disabled
Message: ** media-player-keys plugin enabled
Message: ** ontop plugin enabled
Message: ** opensubtitles plugin enabled
Message: ** properties plugin enabled
Message: ** pythonconsole plugin enabled
Message: ** recent plugin enabled
Message: ** rotation plugin enabled
Message: ** sample-vala plugin enabled
Message: ** samplepython plugin enabled
Message: ** save-file plugin enabled
Message: ** screensaver plugin enabled
Message: ** screenshot plugin enabled
Message: ** skipto plugin enabled
Message: ** variable-rate plugin enabled
Message: ** vimeo plugin enabled
Message:    zeitgeist-dp plugin disabled
Message: ** Nautilus properties page enabled
Message: End options
Build targets in project: 73
Found ninja-1.8.2 at /nix/store/lkq22bdn5xnchrv2nrhafprgl2srllpn-ninja-1.8.2/bin/ninja
meson: enabled parallel building
building
build flags: -j32 -l32
[1/164] Generating griloresources_c with a custom command.
[2/164] Generating griloresources_h with a custom command.
[3/164] Generating totem-video-thumbnailer.1 with a custom command.
[4/164] Compiling C object 'src/gst/src@gst@@totemtimehelpers@sta/totem-time-helpers.c.o'.
[5/164] Linking static target src/gst/libtotemtimehelpers.a.
[6/164] Compiling C object 'src/gst/src@gst@@totemgsthelpers@sta/totem-gst-helpers.c.o'.
[7/164] Compiling C object 'src/gst/src@gst@@test-time@exe/test-time.c.o'.
[8/164] Compiling C object 'src/src@@totem-video-thumbnailer@exe/totem-resources.c.o'.
[9/164] Linking static target src/gst/libtotemgsthelpers.a.
[10/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-toggle-pixbuf-renderer.c.o'.
../subprojects/libgd/libgd/gd-toggle-pixbuf-renderer.c: In function 'render_activity':
../subprojects/libgd/libgd/gd-toggle-pixbuf-renderer.c:107:3: warning: 'gtk_paint_spinner' is deprecated: Use 'GtkStyleContext and gtk_render_icon'
 instead [-Wdeprecated-declarations]
   gtk_paint_spinner (gtk_widget_get_style (widget),
   ^~~~~~~~~~~~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:273:0,
                 from ../subprojects/libgd/libgd/gd-toggle-pixbuf-renderer.h:27,
                 from ../subprojects/libgd/libgd/gd-toggle-pixbuf-renderer.c:22:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/deprecated/gtkstyle.h:694:6: note: declared here
 void gtk_paint_spinner           (GtkStyle           *style,
      ^~~~~~~~~~~~~~~~~
../subprojects/libgd/libgd/gd-toggle-pixbuf-renderer.c:107:3: warning: 'gtk_widget_get_style' is deprecated: Use 'gtk_widget_get_style_context' ins
tead [-Wdeprecated-declarations]
   gtk_paint_spinner (gtk_widget_get_style (widget),
   ^~~~~~~~~~~~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:273:0,
                 from ../subprojects/libgd/libgd/gd-toggle-pixbuf-renderer.h:27,
                 from ../subprojects/libgd/libgd/gd-toggle-pixbuf-renderer.c:22:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/deprecated/gtkstyle.h:742:13: note: declared here
 GtkStyle *  gtk_widget_get_style          (GtkWidget            *widget);
             ^~~~~~~~~~~~~~~~~~~~
[11/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-types-catalog.c.o'.
[12/164] Generating totem-uri-schemes.h with a meson_exe.py custom command.
[13/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-styled-text-renderer.c.o'.
[14/164] Compiling C object 'src/properties/src@properties@@libbaconvideowidgetproperties@sta/bacon-video-widget-properties.c.o'.
[15/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-entry-focus-hack.c.o'.
../subprojects/libgd/libgd/gd-entry-focus-hack.c: In function 'send_focus_change':
../subprojects/libgd/libgd/gd-entry-focus-hack.c:33:3: warning: 'gdk_display_get_device_manager' is deprecated: Use 'gdk_display_get_default_seat'
instead [-Wdeprecated-declarations]
   device_manager = gdk_display_get_device_manager (gtk_widget_get_display (widget));
   ^~~~~~~~~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkscreen.h:32:0,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:31,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from ../subprojects/libgd/libgd/gd-entry-focus-hack.h:25,
                 from ../subprojects/libgd/libgd/gd-entry-focus-hack.c:22:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkdisplay.h:171:20: note: declared here
 GdkDeviceManager * gdk_display_get_device_manager (GdkDisplay *display);
                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../subprojects/libgd/libgd/gd-entry-focus-hack.c:34:3: warning: 'gdk_device_manager_list_devices' is deprecated [-Wdeprecated-declarations]
   devices = gdk_device_manager_list_devices (device_manager, GDK_DEVICE_TYPE_MASTER);
   ^~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkdisplay.h:32:0,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkscreen.h:32,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:31,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from ../subprojects/libgd/libgd/gd-entry-focus-hack.h:25,
                 from ../subprojects/libgd/libgd/gd-entry-focus-hack.c:22:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkdevicemanager.h:41:14: note: declared here
 GList *      gdk_device_manager_list_devices       (GdkDeviceManager *device_manager,
              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../subprojects/libgd/libgd/gd-entry-focus-hack.c:35:3: warning: 'gdk_device_manager_list_devices' is deprecated [-Wdeprecated-declarations]
   devices = g_list_concat (devices, gdk_device_manager_list_devices (device_manager, GDK_DEVICE_TYPE_SLAVE));
   ^~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkdisplay.h:32:0,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkscreen.h:32,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:31,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from ../subprojects/libgd/libgd/gd-entry-focus-hack.h:25,
                 from ../subprojects/libgd/libgd/gd-entry-focus-hack.c:22:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkdevicemanager.h:41:14: note: declared here
 GList *      gdk_device_manager_list_devices       (GdkDeviceManager *device_manager,
              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../subprojects/libgd/libgd/gd-entry-focus-hack.c:36:3: warning: 'gdk_device_manager_list_devices' is deprecated [-Wdeprecated-declarations]
   devices = g_list_concat (devices, gdk_device_manager_list_devices (device_manager, GDK_DEVICE_TYPE_FLOATING));
   ^~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkdisplay.h:32:0,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkscreen.h:32,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:31,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from ../subprojects/libgd/libgd/gd-entry-focus-hack.h:25,
                 from ../subprojects/libgd/libgd/gd-entry-focus-hack.c:22:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gdk/gdkdevicemanager.h:41:14: note: declared here
 GList *      gdk_device_manager_list_devices       (GdkDeviceManager *device_manager,
              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[16/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-main-view-generic.c.o'.
[17/164] Linking static target src/properties/liblibbaconvideowidgetproperties.a.
[18/164] Generating totem-mime-types.h with a meson_exe.py custom command.
[19/164] Compiling C object 'src/src@@totem-video-thumbnailer@exe/totem-video-thumbnailer.c.o'.
[20/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-icon-utils.c.o'.
[21/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-main-list-view.c.o'.
[22/164] Compiling C object 'src/gst/src@gst@@totemgstpixbufhelpers@sta/totem-gst-pixbuf-helpers.c.o'.
[23/164] Generating org.gnome.totem.enums.xml with a meson_exe.py custom command.
[24/164] Generating bacon-video-widget-enums.h with a meson_exe.py custom command.
[25/164] Linking static target src/gst/libtotemgstpixbufhelpers.a.
[26/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-two-lines-renderer.c.o'.
[27/164] Compiling Vala source ../src/plugins/rotation/bacon-video.vapi ../src/plugins/rotation/totem-rotation-plugin.vala.
FAILED: src/plugins/rotation/src@plugins@rotation@@rotation@sha/totem-rotation-plugin.c src/plugins/rotation/rotation.h src/plugins/rotation/rotati
on.vapi
valac -C --pkg clutter-gtk-1.0 --pkg cogl-pango-1.0 --pkg libpeas-1.0 --pkg gtk+-3.0 --color=always --directory src/plugins/rotation/src@plugins@ro
tation@@rotation@sha --basedir ../src/plugins/rotation --library rotation --header src/plugins/rotation/rotation.h --vapi ../rotation.vapi --girdir
=/tmp/nix-build-totem-3.26.1.drv-1/totem-3.26.1/build/src --pkg=Totem-1.0 ../src/plugins/rotation/bacon-video.vapi ../src/plugins/rotation/totem-ro
tation-plugin.vala
error: Package `Totem-1.0' not found in specified Vala API directories or GObject-Introspection GIR directories
Compilation failed: 1 error(s), 0 warning(s)
[28/164] Compiling Vala source ../src/plugins/sample-vala/totem-sample-vala-plugin.vala.
FAILED: src/plugins/sample-vala/src@plugins@sample-vala@@sample-vala@sha/totem-sample-vala-plugin.c src/plugins/sample-vala/sample-vala.h src/plugi
ns/sample-vala/sample-vala.vapi
valac -C --pkg libpeas-1.0 --pkg gtk+-3.0 --color=always --directory src/plugins/sample-vala/src@plugins@sample-vala@@sample-vala@sha --basedir ../
src/plugins/sample-vala --library sample-vala --header src/plugins/sample-vala/sample-vala.h --vapi ../sample-vala.vapi --girdir=/tmp/nix-build-tot
em-3.26.1.drv-1/totem-3.26.1/build/src --pkg=Totem-1.0 ../src/plugins/sample-vala/totem-sample-vala-plugin.vala
error: Package `Totem-1.0' not found in specified Vala API directories or GObject-Introspection GIR directories
Compilation failed: 1 error(s), 0 warning(s)
[29/164] Compiling C object 'src/src@@totem_player@sta/totem-interface.c.o'.
[30/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-main-icon-view.c.o'.
../subprojects/libgd/libgd/gd-main-icon-view.c: In function 'gd_main_icon_view_draw':
../subprojects/libgd/libgd/gd-main-icon-view.c:309:4: warning: 'gtk_style_context_get_border_color' is deprecated: Use 'gtk_render_frame' instead [
-Wdeprecated-declarations]
    gtk_style_context_get_border_color (context,
    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkicontheme.h:27:0,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:123,
                 from ../subprojects/libgd/libgd/gd-main-icon-view.h:26,
                 from ../subprojects/libgd/libgd/gd-main-icon-view.c:22:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkstylecontext.h:1205:6: note: declared here
 void gtk_style_context_get_border_color     (GtkStyleContext *context,
      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[31/164] Compiling C object 'src/src@@totem_player@sta/totem-time-label.c.o'.
[32/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-main-view.c.o'.
[33/164] Compiling C object 'src/src@@totem-gallery-thumbnailer@exe/totem-gallery-thumbnailer.c.o'.
[34/164] Linking target src/gst/test-time.
[35/164] Compiling C object 'subprojects/libgd/libgd/subprojects@libgd@libgd@@gd@sta/gd-tagged-entry.c.o'.
[36/164] Generating apple-trailers.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/apple-trailers/apple-trailers.plugin.
[37/164] Generating ontop.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/ontop/ontop.plugin.
[38/164] Compiling C object 'src/src@@totem-properties-page@sha/totem-properties-main.c.o'.
In file included from ../src/totem-properties-main.c:34:0:
/nix/store/xsxv4l0b6r9xwhd4xalp5v4764jghcn1-nautilus-3.28.1/include/nautilus/libnautilus-extension/nautilus-extension-types.h:31:2: warning: #warni
ng "This header is deprecated, include <nautilus-extension.h> instead." [-Wcpp]
 #warning "This header is deprecated, include <nautilus-extension.h> instead."
  ^~~~~~~
[39/164] Generating bacon-video-widget-enums.c with a meson_exe.py custom command.
[40/164] Generating autoload-subtitles.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/autoload-subtitles/autoload-subtitles.plugin.
[41/164] Compiling C object 'src/backend/src@backend@@baconvideowidget@sta/bacon-time-label.c.o'.
[42/164] Generating screenshot.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/screenshot/screenshot.plugin.
[43/164] Compiling C object 'src/backend/src@backend@@baconvideowidget@sta/bacon-video-controls-actor.c.o'.
../src/backend/bacon-video-controls-actor.c: In function 'bacon_video_controls_actor_constructed':
../src/backend/bacon-video-controls-actor.c:65:2: warning: 'gtk_widget_override_background_color' is deprecated [-Wdeprecated-declarations]
  gtk_widget_override_background_color (gtk_clutter_actor_get_widget (GTK_CLUTTER_ACTOR (object)), 0, &transparent);
  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkapplication.h:27:0,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkwindow.h:33,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkdialog.h:32,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkaboutdialog.h:30,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:31,
                 from /nix/store/mdrg8xpzhllcjwh77549k41hpm9cs3b6-clutter-gtk-1.8.4/include/clutter-gtk-1.0/clutter-gtk/gtk-clutter-actor.h:31,
                 from /nix/store/mdrg8xpzhllcjwh77549k41hpm9cs3b6-clutter-gtk-1.8.4/include/clutter-gtk-1.0/clutter-gtk/clutter-gtk.h:8,
                 from ../src/backend/bacon-video-controls-actor.h:26,
                 from ../src/backend/bacon-video-controls-actor.c:24:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkwidget.h:1148:14: note: declared here
 void         gtk_widget_override_background_color (GtkWidget     *widget,
              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/backend/bacon-video-controls-actor.c: In function 'disable_popover_transitions':
../src/backend/bacon-video-controls-actor.c:100:2: warning: 'gtk_popover_set_transitions_enabled' is deprecated [-Wdeprecated-declarations]
  gtk_popover_set_transitions_enabled (popover, FALSE);
  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkmenubutton.h:30:0,
                 from /nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtk.h:142,
                 from /nix/store/mdrg8xpzhllcjwh77549k41hpm9cs3b6-clutter-gtk-1.8.4/include/clutter-gtk-1.0/clutter-gtk/gtk-clutter-actor.h:31,
                 from /nix/store/mdrg8xpzhllcjwh77549k41hpm9cs3b6-clutter-gtk-1.8.4/include/clutter-gtk-1.0/clutter-gtk/clutter-gtk.h:8,
                 from ../src/backend/bacon-video-controls-actor.h:26,
                 from ../src/backend/bacon-video-controls-actor.c:24:
/nix/store/4wvzx1n7fgq3vq16bw79412ynzp8iyx6-gtk+3-3.22.30-dev/include/gtk-3.0/gtk/gtkpopover.h:101:17: note: declared here
 void            gtk_popover_set_transitions_enabled (GtkPopover *popover,
                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[44/164] Compiling C object 'src/src@@totem-properties-page@sha/totem-properties-view.c.o'.
[45/164] Generating totem-im-status.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/im-status/totem-im-status.plugin.
[46/164] Generating recent.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/recent/recent.plugin.
[47/164] Generating media-player-keys.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/media-player-keys/media-player-keys.plugin.
[48/164] Generating movie-properties.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/properties/movie-properties.plugin.
[49/164] Generating pythonconsole.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/pythonconsole/pythonconsole.plugin.
[50/164] Generating gromit.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/gromit/gromit.plugin.
[51/164] Generating skipto.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/skipto/skipto.plugin.
[52/164] Generating screensaver.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/screensaver/screensaver.plugin.
[53/164] Generating org.gnome.Totem.appdata.xml_merge with a custom command.
[54/164] Generating variable-rate.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/variable-rate/variable-rate.plugin.
[55/164] Generating opensubtitles.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/opensubtitles/opensubtitles.plugin.
[56/164] Generating vimeo.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/vimeo/vimeo.plugin.
[57/164] Generating org.gnome.Totem.desktop_merge with a custom command.
[58/164] Generating dbusservice.plugin with a custom command.
Generating and caching the translation database
Merging translations into src/plugins/dbusservice/dbusservice.plugin.
ninja: build stopped: subcommand failed.
builder for '/nix/store/v6hk93bsql8xf8c00y0aqk1lbvxb3g53-totem-3.26.1.drv' failed with exit code 1
error: build of '/nix/store/v6hk93bsql8xf8c00y0aqk1lbvxb3g53-totem-3.26.1.drv' failed
```
