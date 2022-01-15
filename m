From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build 32-bit json-glib on machine with large XFS filesystem
Date: Sat, 15 Jan 2022 00:59:43 +0000
Message-ID: <68241.c1013566585@nixpkgs.nixlore.dev>
In-Reply-To: <68241@nixpkgs.nixlore.dev>
References: <68241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68241#issuecomment-1013566585
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind. With this, `pkgsi686Linux.wayland` fails to build like this:
```
Option buildtype is: plain [default: debugoptimized]                                                                                                                                  
Found ninja-1.10.2 at /nix/store/zlmwizbfpiv03syam0gii1z62gmlwrbp-ninja-1.10.2/bin/ninja                                                                                              
meson: enabled parallel building                                                           
building                                                                                   
build flags: -j64 -l64                                                                     
[1/107] Generating wayland-architecture.png with a custom command.c.or.c.o output)
FAILED: doc/doxygen/xml/wayland-architecture.png
/nix/store/d6gfwa3s6rlg0niysv0pwcpa77gcaiqq-graphviz-2.49.3/bin/dot -Tpng -odoc/doxygen/xml/wayland-architecture.png ../doc/doxygen/dot/wayland-architecture.gv
Format: "png" not recognized. No formats found.
Perhaps "dot -c" needs to be run (with installer's privileges) to register the plugins?
[2/107] Generating wayland-architecture.map with a custom command
FAILED: doc/doxygen/xml/wayland-architecture.map
/nix/store/d6gfwa3s6rlg0niysv0pwcpa77gcaiqq-graphviz-2.49.3/bin/dot -Tcmapx_np -odoc/doxygen/xml/wayland-architecture.map ../doc/doxygen/dot/wayland-architecture.gv
Format: "cmapx_np" not recognized. No formats found.
Perhaps "dot -c" needs to be run (with installer's privileges) to register the plugins?
[3/107] Generating x-architecture.png with a custom command
FAILED: doc/doxygen/xml/x-architecture.png                                                 
/nix/store/d6gfwa3s6rlg0niysv0pwcpa77gcaiqq-graphviz-2.49.3/bin/dot -Tpng -odoc/doxygen/xml/x-architecture.png ../doc/doxygen/dot/x-architecture.gv
Format: "png" not recognized. No formats found.
Perhaps "dot -c" needs to be run (with installer's privileges) to register the plugins?
[4/107] Generating x-architecture.map with a custom command
FAILED: doc/doxygen/xml/x-architecture.map                                                 
/nix/store/d6gfwa3s6rlg0niysv0pwcpa77gcaiqq-graphviz-2.49.3/bin/dot -Tcmapx_np -odoc/doxygen/xml/x-architecture.map ../doc/doxygen/dot/x-architecture.gv
Format: "cmapx_np" not recognized. No formats found.
Perhaps "dot -c" needs to be run (with installer's privileges) to register the plugins?
[8/107] Generating Architecture.xml with a custom commandand
warning: failed to load external entity "../doc/publican/images/x-architecture.map"
warning: failed to load external entity "../doc/publican/images/wayland-architecture.map"
[14/107] Generating man-pages-3 with a custom commandayland-os.c.o[Kker.c.o
/build/wayland-1.19.0/cursor/wayland-cursor.c:510: warning: argument 'cursor' of command @param is not found in the argument list of wl_cursor_frame(struct wl_cursor *_cursor, uint32_t time)
/build/wayland-1.19.0/cursor/wayland-cursor.c:520: warning: The following parameter of wl_cursor_frame(struct wl_cursor *_cursor, uint32_t time) is not documented:
  parameter '_cursor'                                                                      
/build/wayland-1.19.0/cursor/wayland-cursor.c:458: warning: argument 'cursor' of command @param is not found in the argument list of wl_cursor_frame_and_duration(struct wl_cursor *_cursor, uint32_t time, uint32_t *duration)
/build/wayland-1.19.0/cursor/wayland-cursor.c:471: warning: The following parameter of wl_cursor_frame_and_duration(struct wl_cursor *_cursor, uint32_t time, uint32_t *duration) is not documented:
  parameter '_cursor'                                                                      
/build/wayland-1.19.0/cursor/wayland-cursor.c:147: warning: argument 'image' of command @param is not found in the argument list of wl_cursor_image_get_buffer(struct wl_cursor_image *_img)
/build/wayland-1.19.0/cursor/wayland-cursor.c:155: warning: The following parameter of wl_cursor_image_get_buffer(struct wl_cursor_image *_img) is not documented:
  parameter '_img'                                                                         
/build/wayland-1.19.0/cursor/wayland-cursor.c:510: warning: argument 'cursor' of command @param is not found in the argument list of wl_cursor_frame(struct wl_cursor *_cursor, uint32_t time)
/build/wayland-1.19.0/cursor/wayland-cursor.h:86: warning: The following parameter of wl_cursor_frame(struct wl_cursor *_cursor, uint32_t time) is not documented:
  parameter '_cursor'                                                                      
/build/wayland-1.19.0/cursor/wayland-cursor.c:458: warning: argument 'cursor' of command @param is not found in the argument list of wl_cursor_frame_and_duration(struct wl_cursor *_cursor, uint32_t time, uint32_t *duration)
/build/wayland-1.19.0/cursor/wayland-cursor.h:89: warning: The following parameter of wl_cursor_frame_and_duration(struct wl_cursor *_cursor, uint32_t time, uint32_t *duration) is not documented:
  parameter '_cursor'                                                                      
/build/wayland-1.19.0/cursor/wayland-cursor.c:147: warning: argument 'image' of command @param is not found in the argument list of wl_cursor_image_get_buffer(struct wl_cursor_image *_img)
/build/wayland-1.19.0/cursor/wayland-cursor.h:83: warning: The following parameter of wl_cursor_image_get_buffer(struct wl_cursor_image *_img) is not documented:
  parameter '_img'                                                                         
[21/107] Compiling C object src/libwayland-private.a.p/connection.c.oo capture output)
ninja: build stopped: subcommand failed.                                                   
builder for '/nix/store/60dlfjzb0nw2wh7ym63n01a7fnh5y50c-wayland-1.19.0.drv' failed with exit code 1
```
