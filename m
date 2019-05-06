From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt 5.12.0 -> 5.12.3 WIP
Date: Mon, 06 May 2019 06:15:30 +0000
Message-ID: <60119.c489510580@nixpkgs.nixlore.dev>
In-Reply-To: <60119@nixpkgs.nixlore.dev>
References: <60119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60119#issuecomment-489510580
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current patch compiles, but does not work with X11: a KDE system with it does not start the graphical login `sddm`.

This is the configuration report of Qt 5.12.0 next to that of Qt 5.12.3:
```
Qt Gui:                                                         Qt Gui:
  Accessibility .......................... yes                    Accessibility .......................... yes
  FreeType ............................... yes                    FreeType ............................... yes
    Using system FreeType ................ yes                      Using system FreeType ................ yes
  HarfBuzz ............................... yes                    HarfBuzz ............................... yes
    Using system HarfBuzz ................ yes                      Using system HarfBuzz ................ yes
  Fontconfig ............................. yes                    Fontconfig ............................. yes
  Image formats:                                                  Image formats:
    GIF .................................. yes                      GIF .................................. yes
    ICO .................................. yes                      ICO .................................. yes
    JPEG ................................. yes                      JPEG ................................. yes
      Using system libjpeg ............... yes                        Using system libjpeg ............... yes
    PNG .................................. yes                      PNG .................................. yes
      Using system libpng ................ yes                        Using system libpng ................ yes
  EGL .................................... yes                    EGL .................................... yes
  OpenVG ................................. no                     OpenVG ................................. no
  OpenGL:                                                         OpenGL:
    Desktop OpenGL ....................... yes                      Desktop OpenGL ....................... yes
    OpenGL ES 2.0 ........................ no                       OpenGL ES 2.0 ........................ no
    OpenGL ES 3.0 ........................ no                       OpenGL ES 3.0 ........................ no
    OpenGL ES 3.1 ........................ no                       OpenGL ES 3.1 ........................ no
    OpenGL ES 3.2 ........................ no                       OpenGL ES 3.2 ........................ no
  Vulkan ................................. no                     Vulkan ................................. no
  Session Management ..................... yes                    Session Management ..................... yes
Features used by QPA backends:                                  Features used by QPA backends:
  evdev .................................. yes                    evdev .................................. yes
  libinput ............................... yes                    libinput ............................... yes
  INTEGRITY HID .......................... no                     INTEGRITY HID .......................... no
  mtdev .................................. no                     mtdev .................................. no
  tslib .................................. no                     tslib .................................. no
  xkbcommon-evdev ........................ yes                |   xkbcommon .............................. yes
                                                              >   X11 specific:
                                                              >     XLib ................................. no
                                                              >     XCB Xlib ............................. no
                                                              >     EGL on X11 ........................... no
QPA backends:                                                   QPA backends:
  DirectFB ............................... no                     DirectFB ............................... no
  EGLFS .................................. no                     EGLFS .................................. no
  LinuxFB ................................ no                     LinuxFB ................................ no
  VNC .................................... yes                    VNC .................................... yes
  Mir client ............................. no                     Mir client ............................. no
  X11:                                                        |   XCB:
    Using system-provided XCB libraries .. yes                      Using system-provided XCB libraries .. yes
    EGL on X11 ........................... yes                <
    XCB XKB .............................. yes                      XCB XKB .............................. yes
    XLib ................................. yes                <
    XCB render ........................... yes                <
    XCB GLX .............................. yes                <
    XCB XInput ........................... yes                      XCB XInput ........................... yes
    XCB Xlib ............................. yes                |     Native painting (experimental) ....... no
    Using system-provided xkbcommon ...... yes                |     GL integrations:
    Native painting (experimental) ....... yes                |       GLX Plugin ......................... no
                                                              >       EGL-X11 Plugin ..................... no
```
The GLX Plugin and EGL-X11 Plugin are missing, as is the XLib detection.
