From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gexiv2 should enable GI/gobject-introspection
Date: Sun, 23 Nov 2014 02:30:54 +0000
Message-ID: <5089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5089
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build a package depending on that functionality. It is also in the official instructions on https://wiki.gnome.org/Projects/gexiv2/BuildingAndInstalling .
I'd add it myself but it seems nontrivial. In particular, after depending on gobjectIntrospection, and adding `configureFlags = "--enable-introspection"` install fails with

```
install -m 644 gexiv2/gexiv2.h gexiv2/gexiv2-metadata.h gexiv2/gexiv2-managed-stream.h gexiv2/gexiv2-preview-properties.h gexiv2/gexiv2-preview-image.h gexiv2/gexiv2-log.h gexiv2/gexiv2-startup.h /nix/store/hw1q4n8hq5p5v0ffa05qnl280dzqz7wg-gexiv2-0.7.0/include/gexiv2
install -m 644 gexiv2.pc /nix/store/hw1q4n8hq5p5v0ffa05qnl280dzqz7wg-gexiv2-0.7.0/lib/pkgconfig
install -m 644 gexiv2.vapi /nix/store/hw1q4n8hq5p5v0ffa05qnl280dzqz7wg-gexiv2-0.7.0/share/vala/vapi
install -m 644 GExiv2-0.4.gir /nix/store/hw1q4n8hq5p5v0ffa05qnl280dzqz7wg-gexiv2-0.7.0/share/gir-1.0
install -m 644 GExiv2-0.4.typelib `pkg-config gobject-introspection-no-export-1.0 --variable typelibdir`
install: cannot create regular file '/nix/store/ckqwpnj2923abaq9i04ff9mpv9x8bn5p-gobject-introspection-1.40.0/lib/girepository-1.0/GExiv2-0.4.typelib': Permission denied
make: *** [install] Error 1
```

I hope that's trivial to someone else.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5089
