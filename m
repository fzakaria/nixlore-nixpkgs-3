From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr v52: build on Hydra
Date: Fri, 08 Nov 2019 10:29:30 +0000
Message-ID: <72969.c551537704@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969#issuecomment-551537704
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c OK, I've tried to debug crash with GDB, but without much luck. Every run ends with `Thread 1 "firefox" received signal SIG38, Real-time event 38.`. The stack is often corrupted and random. The best stack trace I've got was:
```
Thread 1 "firefox" received signal SIG38, Real-time event 38.
0x00007ffff7deb806 in dl_open_worker () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
(gdb) backtrace
#0  0x00007ffff7deb806 in dl_open_worker () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
#1  0x00007ffff6e4ac31 in _dl_catch_error () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6
#2  0x00007ffff7deb1e7 in _dl_open () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2
#3  0x00007ffff79b6f66 in dlopen_doit () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libdl.so.2
#4  0x00007ffff6e4ac31 in _dl_catch_error () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6
#5  0x00007ffff79b7569 in _dlerror_run () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libdl.so.2
#6  0x00007ffff79b6ff1 in dlopen@@GLIBC_2.2.5 () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libdl.so.2
#7  0x00007ffff08e1ad2 in open_library () from /nix/store/8zin477qzyl9l27a24x4rvrmd7psvycb-libX11-1.6.5/lib/libX11.so.6
#8  0x00007ffff08e1bff in _XNoticeCreateBitmap () from /nix/store/8zin477qzyl9l27a24x4rvrmd7psvycb-libX11-1.6.5/lib/libX11.so.6
#9  0x00007ffff08e2231 in XCreatePixmap () from /nix/store/8zin477qzyl9l27a24x4rvrmd7psvycb-libX11-1.6.5/lib/libX11.so.6
....
```
but it is not the place where it fails - when going in debugger, `XCreatePixmap` function finishes fine, and fails in some upper frame (which is denoted with `(??)`):
```
#9  0x00007fffec91e93f in g_signal_emit () from /nix/store/yfab5qaigzgyqh4njf77b3g76057vw3f-glib-2.54.3/lib/libgobject-2.0.so.0
#10 0x00007ffff5cc70b6 in gtk_widget_realize () from /nix/store/igbys961f13y7jdzy2f53ydg9l8bkc95-gtk+3-3.22.28/lib/libgtk-3.so.0
#11 0x00007fffe8b5677a in ?? () from /nix/store/h1zc97mm7bsp823f5zng8hqr216walx9-firefox-esr-unwrapped-52.7.3esr/lib/firefox-52.7.3/libxul.so
#12 0x00007fffe9221697 in ?? () from /nix/store/h1zc97mm7bsp823f5zng8hqr216walx9-firefox-esr-unwrapped-52.7.3esr/lib/firefox-52.7.3/libxul.so
#13 0x00007fffe9221fef in ?? () from /nix/store/h1zc97mm7bsp823f5zng8hqr216walx9-firefox-esr-unwrapped-52.7.3esr/lib/firefox-52.7.3/libxul.so
#14 0x00007fffe9222534 in ?? () from /nix/store/h1zc97mm7bsp823f5zng8hqr216walx9-firefox-esr-unwrapped-52.7.3esr/lib/firefox-52.7.3/libxul.so
#15 0x00007fffe9439617 in ?? () from /nix/store/h1zc97mm7bsp823f5zng8hqr216walx9-firefox-esr-unwrapped-52.7.3esr/lib/firefox-52.7.3/libxul.so
#16 0x00007fffe94af5d3 in ?? () from /nix/store/h1zc97mm7bsp823f5zng8hqr216walx9-firefox-esr-unwrapped-52.7.3esr/lib/firefox-52.7.3/libxul.so
#17 0x00007fffe94aff29 in ?? () from /nix/store/h1zc97mm7bsp823f5zng8hqr216walx9-firefox-esr-unwrapped-52.7.3esr/lib/firefox-52.7.3/libxul.so
#18 0x00007fffe94b0215 in XRE_main ()
   from /nix/store/h1zc97mm7bsp823f5zng8hqr216walx9-firefox-esr-unwrapped-52.7.3esr/lib/firefox-52.7.3/libxul.so
#19 0x0000000000405ec2 in ?? ()
--Type <RET> for more, q to quit, c to continue without paging--
#20 0x00000000004051fd in ?? ()
#21 0x00007ffff6d43020 in __libc_start_main () from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6
#22 0x000000000040545a in _start ()
```
At this point I don't even know what goes bad

To reproduce (my kernel is 5.3.7):
```
$ export NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/0a70d65fd471e30fc1f300cc4eebaf18b56d90b8.tar.gz

$ export LA=$(nix-build '<nixpkgs>' -A glibcLocales --no-out-link)/lib/locale/locale-archive
these paths will be fetched (3.32 MiB download, 108.94 MiB unpacked):
  /nix/store/vg0s4sl74f5ik64wrrx0q9n6m48vvmgs-glibc-locales-2.26-131
copying path '/nix/store/vg0s4sl74f5ik64wrrx0q9n6m48vvmgs-glibc-locales-2.26-131' from 'https://cache.nixos.org'...

$ nix-build '<nixpkgs>' -A firefox-esr-52
/nix/store/9sxj7bim2iajkh4lv5s1l7872rzkrgk9-firefox-52.9.0esr

$ env -i DISPLAY=:0 LOCALE_ARCHIVE=$LA ./result/bin/firefox --no-remote
Segmentation fault (core dumped)
```
