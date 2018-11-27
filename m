From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.mutter does not compile on i686-linux
Date: Tue, 27 Nov 2018 18:48:44 +0000
Message-ID: <51133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51133
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently tried to install NixOS with gnome on a i686 machine, but ran into trouble when `mutter` would not build. The issue does not seem to exist on x86_64. I see the following errors in both `release-18.09` and `master`:

~~~
  GISCAN   Clutter-2.gir
/nix/store/919xbryjwccvhdw1rf7z44bzia42ymqp-gcc-7.3.0/lib/gcc/i686-unknown-linux-gnu/7.3.0/include/stddef.h:435: syntax error, unexpected identifier in '  __float128 __max_align_f128 __attribute__((__aligned__(__alignof(__float128))));' at '__float128'

  GISCAN   ClutterX11-2.gir
/nix/store/919xbryjwccvhdw1rf7z44bzia42ymqp-gcc-7.3.0/lib/gcc/i686-unknown-linux-gnu/7.3.0/include/stddef.h:435: syntax error, unexpected identifier in '  __float128 __max_align_f128 __attribute__((__aligned__(__alignof(__float128))));' at '__float128'
/nix/store/919xbryjwccvhdw1rf7z44bzia42ymqp-gcc-7.3.0/lib/gcc/i686-unknown-linux-gnu/7.3.0/include/stddef.h:435: syntax error, unexpected identifier in '  __float128 __max_align_f128 __attribute__((__aligned__(__alignof(__float128))));' at '__float128'

  CC       compositor/meta-surface-actor-wayland.lo
core/window.c: In function 'find_monitor_by_winsys_id':
core/window.c:3783:38: error: comparison between signed and unsigned integer expressions [-Werror=sign-compare]
       if (logical_monitor->winsys_id == winsys_id)
                                      ^~
core/window.c: In function 'meta_window_move_resize_internal':
core/window.c:4016:32: error: comparison between signed and unsigned integer expressions [-Werror=sign-compare]
       if (old_output_winsys_id != window->monitor->winsys_id &&
                                ^~
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51133
