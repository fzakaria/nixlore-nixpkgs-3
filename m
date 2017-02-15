From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wip: codelite: init at 10.0
Date: Wed, 15 Feb 2017 03:55:25 +0000
Message-ID: <22816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22816
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fails mid compilation with :

```

[  8%] Building CXX object CodeLite/CMakeFiles/libcodelite.dir/clBitmap.cpp.o
In file included from /nix/store/9kh6hb2yvk8fqa24cwnrch7ach9crl1m-glib-2.50.2-dev/include/glib-2.0/glib/galloca.h:32:0,
                 from /nix/store/9kh6hb2yvk8fqa24cwnrch7ach9crl1m-glib-2.50.2-dev/include/glib-2.0/glib.h:30,
                 from /nix/store/9kh6hb2yvk8fqa24cwnrch7ach9crl1m-glib-2.50.2-dev/include/glib-2.0/gobject/gbinding.h:28,
                 from /nix/store/9kh6hb2yvk8fqa24cwnrch7ach9crl1m-glib-2.50.2-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/9kh6hb2yvk8fqa24cwnrch7ach9crl1m-glib-2.50.2-dev/include/glib-2.0/gio/gioenums.h:28,
                 from /nix/store/9kh6hb2yvk8fqa24cwnrch7ach9crl1m-glib-2.50.2-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/9kh6hb2yvk8fqa24cwnrch7ach9crl1m-glib-2.50.2-dev/include/glib-2.0/gio/gio.h:26,
                 from /nix/store/a1ljglvb7yi6j5p1vav1b6i7prjmfcfi-gtk+-2.24.31-dev/include/gtk-2.0/gdk/gdkapplaunchcontext.h:30,
                 from /nix/store/a1ljglvb7yi6j5p1vav1b6i7prjmfcfi-gtk+-2.24.31-dev/include/gtk-2.0/gdk/gdk.h:32,
                 from /nix/store/a1ljglvb7yi6j5p1vav1b6i7prjmfcfi-gtk+-2.24.31-dev/include/gtk-2.0/gtk/gtk.h:32,
                 from /tmp/nix-build-codelite-10.0.drv-0/codelite-10.0-src/CodeLite/clBitmap.cpp:6:
/nix/store/9kh6hb2yvk8fqa24cwnrch7ach9crl1m-glib-2.50.2-dev/include/glib-2.0/glib/gtypes.h:32:24: fatal error: glibconfig.h: No such file or directory

```

I assume the issue has something to do with cmake/Modules/FindGLIB2.cmake. The missing file seems to be at ${glib.out}/lib/glib-2.0/include/ . Is the include folder actually supposed to be there?

edit: ok, it compiles and installs now. Didn't do much testing yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22816
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
