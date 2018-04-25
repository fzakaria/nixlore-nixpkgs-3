From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdk-pixbuf depends on shared-mime-info
Date: Wed, 25 Apr 2018 17:22:28 +0000
Message-ID: <39493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gdk-pixbuf` needs data from `shared-mime-info` to be available in `XDG_DATA_DIRS` to work correctly. At the moment, we are [patching it](https://github.com/NixOS/nixpkgs/commit/4b2f3971981272b79da7f87b639ca8854a6ea89c#diff-e44a78d3394d7e2fa4cb29c7458db17b) to use the inaccurate guessing it resorts to on non-Linux platforms, but it is, well, inaccurate. It is probably also the reason why some [installed tests](https://github.com/NixOS/nixpkgs/commit/ad589329e71cde816a7ec8f2779ff368ce51a622) fail with “Unrecognized image file format”.

- We could `wrapProgram` every executable that uses `gdk-pixbuf` (transitively). Even things like [emacs](https://github.com/NixOS/nixpkgs/issues/37696), very tiresome.
- We could patch `gdk-pixbuf` to modify the `XDG_DATA_DIRs` environment. A terrible idea, since [`g_setenv`](https://developer.gnome.org/glib/stable/glib-Miscellaneous-Utility-Functions.html#g-setenv) it is not thread-safe.
- We could hard-code the `shared-mime-info` path to `glib`. If `gdk-pixbuf` is built with mime-sniffing (build system will set `GDK_PIXBUF_USE_GIO_MIME`), a module loader internal function will call [`g_content_type_guess`](https://github.com/GNOME/gdk-pixbuf/blob/55776b0d13f7e06b529346d8fc008d28c63f3766/gdk-pixbuf/gdk-pixbuf-io.c#L864), [which calls](https://github.com/GNOME/glib/blob/777f1fc5d7692cf27bfe51387840d4066c98cbf8/gio/gcontenttype.c#L632) xdgmime functions, which during [initialization](https://github.com/GNOME/glib/blob/777f1fc5d7692cf27bfe51387840d4066c98cbf8/gio/xdgmime/xdgmime.c#L452) traverse [data dirs](https://github.com/GNOME/glib/blob/777f1fc5d7692cf27bfe51387840d4066c98cbf8/gio/xdgmime/xdgmime.c#L258); the lattermost file is probably the right place.

A testcase that will fail if we build gdk-pixbuf with MIME sniffing
```nix
with import <nixpkgs> { };
with pkgs;

let
  testSrc = writeText "test.c" ''
    #include <gdk-pixbuf/gdk-pixbuf.h>
    #include <glib.h>

    int main(int argc, char const *argv[]) {
        GError* err = NULL;
        if (gdk_pixbuf_new_from_file("${nixos-artwork.wallpapers.gnome-dark}/share/artwork/gnome/Gnome_Dark.png", &err) == NULL) {
            g_error("%s", err->message);
            return 1;
        }

        return 0;
    }
  '';
in runCommand "gdk-pixbuf-loading-test" {
    buildInputs = [ gdk_pixbuf pkgconfig gcc ];
  } ''
    cc \
      $(pkg-config --cflags gdk-pixbuf-2.0) \
      $(pkg-config --libs gdk-pixbuf-2.0) \
      ${testSrc} -o test

    mkdir -p $out
    mv test $out/test

    $out/test
  ''
```
cc @peti @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39493
