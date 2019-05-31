From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weston: 5.0.0 -> 6.0.0
Date: Fri, 31 May 2019 20:43:59 +0000
Message-ID: <58522.c497853988@nixpkgs.nixlore.dev>
In-Reply-To: <58522@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522#issuecomment-497853988
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `nix-review` the rebuilds are fine.

For the log:

File differences with:
```
postPatch = ''
       substituteInPlace meson.build --replace "version: '6.0.0'" "version: '5.0.0'"
       substituteInPlace meson.build --replace "libweston_major = 6" "libweston_major = 5"
'';
```

# westonLite

## file list

    @@ -1,87 +1,78 @@
     bin
     bin/wcap-decode
     bin/weston
    +bin/weston-calibrator
    +bin/weston-debug
     bin/weston-info
     bin/weston-launch
    +bin/weston-screenshooter
     bin/weston-terminal
    +bin/weston-touch-calibrator
     include
     include/libweston-5
     include/libweston-5/compositor-drm.h
     include/libweston-5/compositor-fbdev.h
     include/libweston-5/compositor-headless.h
    -include/libweston-5/compositor-rdp.h
     include/libweston-5/compositor-wayland.h
     include/libweston-5/compositor-x11.h
     include/libweston-5/compositor.h
     include/libweston-5/config-parser.h
     include/libweston-5/libweston-desktop.h
     include/libweston-5/matrix.h
     include/libweston-5/plugin-registry.h
     include/libweston-5/timeline-object.h
     include/libweston-5/version.h
     include/libweston-5/windowed-output-api.h
    -include/libweston-5/xwayland-api.h
     include/libweston-5/zalloc.h
     include/weston
     include/weston/ivi-layout-export.h
     include/weston/weston.h
     lib
     lib/libweston-5
    -lib/libweston-5.la
     lib/libweston-5.so
     lib/libweston-5.so.0
     lib/libweston-5.so.0.0.0
    -lib/libweston-5/drm-backend.la
     lib/libweston-5/drm-backend.so
    -lib/libweston-5/fbdev-backend.la
     lib/libweston-5/fbdev-backend.so
    -lib/libweston-5/gl-renderer.la
     lib/libweston-5/gl-renderer.so
    -lib/libweston-5/headless-backend.la
     lib/libweston-5/headless-backend.so
    -lib/libweston-5/wayland-backend.la
     lib/libweston-5/wayland-backend.so
    -lib/libweston-5/x11-backend.la
     lib/libweston-5/x11-backend.so
    -lib/libweston-5/xwayland.la
    -lib/libweston-5/xwayland.so
    -lib/libweston-desktop-5.la
     lib/libweston-desktop-5.so
     lib/libweston-desktop-5.so.0
     lib/libweston-desktop-5.so.0.0.0
     lib/pkgconfig
     lib/pkgconfig/libweston-5.pc
     lib/pkgconfig/libweston-desktop-5.pc
     lib/pkgconfig/weston.pc
     lib/weston
    -lib/weston/desktop-shell.la
    +lib/weston/cms-colord.so
    +lib/weston/cms-static.so
     lib/weston/desktop-shell.so
    -lib/weston/fullscreen-shell.la
     lib/weston/fullscreen-shell.so
    -lib/weston/hmi-controller.la
     lib/weston/hmi-controller.so
    -lib/weston/ivi-shell.la
     lib/weston/ivi-shell.so
    -lib/weston/screen-share.la
     lib/weston/screen-share.so
    +lib/weston/systemd-notify.so
     libexec
     libexec/weston-desktop-shell
     libexec/weston-ivi-shell-user-interface
     libexec/weston-keyboard
    -libexec/weston-screenshooter
    -libexec/weston-simple-im
     share
     share/man
     share/man/man1
    +share/man/man1/weston-debug.1.gz
     share/man/man1/weston.1.gz
     share/man/man5
     share/man/man5/weston.ini.5.gz
     share/man/man7
     share/man/man7/weston-drm.7.gz
    +share/pkgconfig
    +share/pkgconfig/libweston-5-protocols.pc
     share/wayland-sessions
     share/wayland-sessions/weston.desktop
     share/weston
     share/weston/background.png
     share/weston/border.png
     share/weston/fullscreen.png
     share/weston/home.png
    @@ -92,14 +83,16 @@
     share/weston/icon_ivi_simple-egl.png
     share/weston/icon_ivi_simple-shm.png
     share/weston/icon_ivi_smoke.png
     share/weston/icon_terminal.png
     share/weston/icon_window.png
     share/weston/panel.png
     share/weston/pattern.png
    +share/weston/protocols
    +share/weston/protocols/weston-debug.xml
     share/weston/random.png
     share/weston/sidebyside.png
     share/weston/sign_close.png
     share/weston/sign_maximize.png
     share/weston/sign_minimize.png
     share/weston/terminal.png
     share/weston/tiling.png

# weston

## file list

    @@ -1,13 +1,17 @@
     bin
     bin/wcap-decode
     bin/weston
    +bin/weston-calibrator
    +bin/weston-debug
     bin/weston-info
     bin/weston-launch
    +bin/weston-screenshooter
     bin/weston-terminal
    +bin/weston-touch-calibrator
     include
     include/libweston-5
     include/libweston-5/compositor-drm.h
     include/libweston-5/compositor-fbdev.h
     include/libweston-5/compositor-headless.h
     include/libweston-5/compositor-rdp.h
     include/libweston-5/compositor-wayland.h
    @@ -23,68 +27,57 @@
     include/libweston-5/xwayland-api.h
     include/libweston-5/zalloc.h
     include/weston
     include/weston/ivi-layout-export.h
     include/weston/weston.h
     lib
     lib/libweston-5
    -lib/libweston-5.la
     lib/libweston-5.so
     lib/libweston-5.so.0
     lib/libweston-5.so.0.0.0
    -lib/libweston-5/drm-backend.la
     lib/libweston-5/drm-backend.so
    -lib/libweston-5/fbdev-backend.la
     lib/libweston-5/fbdev-backend.so
    -lib/libweston-5/gl-renderer.la
     lib/libweston-5/gl-renderer.so
    -lib/libweston-5/headless-backend.la
     lib/libweston-5/headless-backend.so
    -lib/libweston-5/rdp-backend.la
     lib/libweston-5/rdp-backend.so
    -lib/libweston-5/wayland-backend.la
     lib/libweston-5/wayland-backend.so
    -lib/libweston-5/x11-backend.la
     lib/libweston-5/x11-backend.so
    -lib/libweston-5/xwayland.la
     lib/libweston-5/xwayland.so
    -lib/libweston-desktop-5.la
     lib/libweston-desktop-5.so
     lib/libweston-desktop-5.so.0
     lib/libweston-desktop-5.so.0.0.0
     lib/pkgconfig
     lib/pkgconfig/libweston-5.pc
     lib/pkgconfig/libweston-desktop-5.pc
     lib/pkgconfig/weston.pc
     lib/weston
    -lib/weston/desktop-shell.la
    +lib/weston/cms-colord.so
    +lib/weston/cms-static.so
     lib/weston/desktop-shell.so
    -lib/weston/fullscreen-shell.la
     lib/weston/fullscreen-shell.so
    -lib/weston/hmi-controller.la
     lib/weston/hmi-controller.so
    -lib/weston/ivi-shell.la
     lib/weston/ivi-shell.so
    -lib/weston/screen-share.la
     lib/weston/screen-share.so
    +lib/weston/systemd-notify.so
     libexec
     libexec/weston-desktop-shell
     libexec/weston-ivi-shell-user-interface
     libexec/weston-keyboard
    -libexec/weston-screenshooter
    -libexec/weston-simple-im
     share
     share/man
     share/man/man1
    +share/man/man1/weston-debug.1.gz
     share/man/man1/weston.1.gz
     share/man/man5
     share/man/man5/weston.ini.5.gz
     share/man/man7
     share/man/man7/weston-drm.7.gz
     share/man/man7/weston-rdp.7.gz
    +share/pkgconfig
    +share/pkgconfig/libweston-5-protocols.pc
     share/wayland-sessions
     share/wayland-sessions/weston.desktop
     share/weston
     share/weston/background.png
     share/weston/border.png
     share/weston/fullscreen.png
     share/weston/home.png
    @@ -95,14 +88,16 @@
     share/weston/icon_ivi_simple-egl.png
     share/weston/icon_ivi_simple-shm.png
     share/weston/icon_ivi_smoke.png
     share/weston/icon_terminal.png
     share/weston/icon_window.png
     share/weston/panel.png
     share/weston/pattern.png
    +share/weston/protocols
    +share/weston/protocols/weston-debug.xml
     share/weston/random.png
     share/weston/sidebyside.png
     share/weston/sign_close.png
     share/weston/sign_maximize.png
     share/weston/sign_minimize.png
     share/weston/terminal.png
     share/weston/tiling.png
