From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 17:01:17 +0000
Message-ID: <42631.c400756424@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400756424
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with the (prossbily missing?) include path (which works on other distros..) The error remains the same:
```
/nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_widget_gtk0.o -c -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/dist/stl_wrappers -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/dist/system_wrappers
 -include /build/firefox-61.0/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DOS_POSIX=1 -DOS_LINUX=1 -DCAIRO_GFX '-DMOZ_APP_NAME="firefox"' -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/build/fir
efox-61.0/widget/gtk -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/widget/gtk -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/ipc/ipdl/_ipdlheaders -I/build/firefox-61.0/ipc/chromium/src -I/build/firefox-61.0/ipc/glue -I/build/firefox
-61.0/layout/generic -I/build/firefox-61.0/layout/xul -I/build/firefox-61.0/other-licenses/atk-1.0 -I/build/firefox-61.0/widget -I/build/firefox-61.0/widget/headless -I/build/firefox-61.0/widget/x11 -I/build/firefox-61.0/obj-x86_64-
pc-linux-gnu/dist/include -I/nix/store/ldf2jk9n7m90nmj23a5r09c1q15wcl2f-nspr-4.19-dev/include -I/nix/store/8c7baa4rsh931m4344r8q345pjkvmaz8-nss-3.38-dev/include/nss -I/nix/store/bdbnng4ss7s2imqrlaq62p8nsjdrj09b-pixman-0.34.0/include
/pixman-1 -fPIC -DMOZILLA_CLIENT -include /build/firefox-61.0/obj-x86_64-pc-linux-gnu/mozilla-config.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare
 -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=fre
e-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-ma
th-errno -pthread -pipe -I/nix/store/2s3dnj7m9ak0sdxx4hwvi5md11qskf0n-icu4c-59.1-dev/include -g -freorder-blocks -O2 -fomit-frame-pointer -I/nix/store/xvf830ng429ds6z66h9dlbzvyiyz45ma-libstartup-notification-0.12/include/startup-not
ification-1.0 -I/build/firefox-61.0/widget/gtk/compat-gtk3 -I/nix/store/hccq34ac0d7dd0c0wfilk9zr9g8y9ha5-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/kcsi934n6paxnhzqh1hjir4glm9qbrc0-glib-2.56.0/lib/glib-2.0/include -I/nix/store/h8
9z2barm3f92cs6z4q05gn9r6f44xmv-cairo-1.15.12-dev/include/cairo -I/nix/store/s01150z6w6dbxgzqch3pms55sz8sqzqh-freetype-2.9-dev/include/freetype2 -I/nix/store/s01150z6w6dbxgzqch3pms55sz8sqzqh-freetype-2.9-dev/include -I/nix/store/2fjy
2kf8cy4phf1fl3v2mc1vgk6gapf2-pango-1.40.14-dev/include/pango-1.0 -I/nix/store/kvpd70mcsspzkqy7znd1qam1l7yncp2k-gdk-pixbuf-2.36.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/g8s8n4sw049rjkmqyc3mcjywwqdpz7ab-atk-2.28.1-dev/include/atk-1.
0 -I/nix/store/kgdk9ajnvaxl9xa7nnqn9alv1adczvvg-gtk+3-3.22.30-dev/include/gtk-3.0/unix-print -I/nix/store/kgdk9ajnvaxl9xa7nnqn9alv1adczvvg-gtk+3-3.22.30-dev/include/gtk-3.0 -I/nix/store/hccq34ac0d7dd0c0wfilk9zr9g8y9ha5-glib-2.56.0-d
ev/include/glib-2.0 -I/nix/store/kcsi934n6paxnhzqh1hjir4glm9qbrc0-glib-2.56.0/lib/glib-2.0/include -I/nix/store/64rpri1x5j9zdw8k40s7ikqmrii995zv-dbus-1.12.8-dev/include/dbus-1.0 -I/nix/store/zsdc9z1vn8nhf3gb9j69r55qb1calqb6-dbus-1.1
2.8-lib/lib/dbus-1.0/include -I/nix/store/rsgwkq0k925lxs38ds45v2qv7lfg0f2q-dbus-glib-0.110-dev/include/dbus-1.0 -Wno-error=shadow -I/nix/store/hccq34ac0d7dd0c0wfilk9zr9g8y9ha5-glib-2.56.0-dev/include/glib-2.0/  -MD -MP -MF .deps/Uni
fied_cpp_widget_gtk0.o.pp   /build/firefox-61.0/obj-x86_64-pc-linux-gnu/widget/gtk/Unified_cpp_widget_gtk0.cpp
In file included from /build/firefox-61.0/obj-x86_64-pc-linux-gnu/widget/gtk/Unified_cpp_widget_gtk2.cpp:20:0:
/build/firefox-61.0/widget/gtk/nsPrintDialogGTK.cpp:36:10: fatal error: gio/gunixfdlist.h: No such file or directory
 #include <gio/gunixfdlist.h>
          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [/build/firefox-61.0/config/rules.mk:1030: Unified_cpp_widget_gtk2.o] Error 1
```
Any further ideas?
