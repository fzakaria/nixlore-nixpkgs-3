From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: 5.3 -> 5.4
Date: Sat, 24 Mar 2018 19:08:27 +0000
Message-ID: <37681.c375917215@nixpkgs.nixlore.dev>
In-Reply-To: <37681@nixpkgs.nixlore.dev>
References: <37681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37681#issuecomment-375917215
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This compiles just fine, however running the binary (rawtherapee) gives the following error:
```
(rawtherapee:22688): Gtk-WARNING **: 20:04:02.974:
  Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL):
  Failed to load /org/gtk/libgtk/icons/16x16/status/image-missing.png:
  Unrecognized image file format (gdk-pixbuf-error-quark, 3)
```

Version 5.3 works just fine.

Ping @viric @jcumming @mahe @the-kenny 

Edit: Here is some interesting bits of the strace of it:
```
openat(AT_FDCWD, "/nix/store/p24xccx2wm6dls7g36pzdl1m1r3p1x5l-rawtherapee-5.4/share/rawtherapee/images/list-remove.png", O_RDONLY) = 8
fstat(8, {st_mode=S_IFREG|0444, st_size=225, ...}) = 0
read(8, "\211PNG\r\n\32\n\0\0\0\rIHDR\0\0\0\20\0\0\0\20\10\6\0\0\0\37\363\377"..., 65536) = 225
read(8, "", 65536)                      = 0
close(8)                                = 0
write(2, "**\nGtk:ERROR:gtkiconhelper.c:494"..., 221**
Gtk:ERROR:gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /org/gtk/libgtk/icons/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
) = 221
rt_sigprocmask(SIG_UNBLOCK, [ABRT], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, ~[RTMIN RT_1], [], 8) = 0
getpid()                                = 4314
gettid()                                = 4314
tgkill(4314, 4314, SIGABRT)             = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
--- SIGABRT {si_signo=SIGABRT, si_code=SI_TKILL, si_pid=4314, si_uid=1000} ---
+++ killed by SIGABRT +++
[1]    4312            strace result/bin/rawtherapee
```

This `result/share/rawtherapee/images/list-remove.png` could cause the problem (but probably all images and this is just the first it tries to load).
