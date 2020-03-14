From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eog: fix broken shared-library path in typelib
Date: Sat, 14 Mar 2020 02:29:14 +0000
Message-ID: <82525.c598999371@nixpkgs.nixlore.dev>
In-Reply-To: <82525@nixpkgs.nixlore.dev>
References: <82525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82525#issuecomment-598999371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding `install_rpath` as it was the only difference I could discern

```patch
diff --git a/src/meson.build b/src/meson.build
index 7416a208..257e28d8 100644
--- a/src/meson.build
+++ b/src/meson.build
@@ -164,6 +164,7 @@ libeog = shared_library(
   link_depends: symbol_map,
   install: true,
   install_dir: eog_pkglibdir,
+  install_rpath: eog_pkglibdir,
 )
 
 libeog_dep = declare_dependency(
```

but no change. The g-ir-scanner args do not seem to be any different either, if I am looking correctly:

### `Eog-3.0.gir`

```
g-ir-scanner: link: gcc -o /build/eog/build/tmp-introspectjja8pfal/Eog-3.0 /build/eog/build/tmp-introspectjja8pfal/Eog-3.0.o -L. -Wl,-rpath,. -Wl,--no-as-needed -L/build/eog/build/src -Wl,-rpath,/build/eog/build/src -L/build/eog/build/jpegutils -Wl,-rpath,/build/eog/build/jpegutils -L/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -Wl,-rpath,/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -L/nix/store/gbxj5zldh47g0rk8k68k1drydby9j9pw-libexif-0.6.21/lib -Wl,-rpath,/nix/store/gbxj5zldh47g0rk8k68k1drydby9j9pw-libexif-0.6.21/lib -L/nix/store/8rs3wbjh05j9wxzqkavnqvy9gx6y6ml4-lcms2-2.9/lib -Wl,-rpath,/nix/store/8rs3wbjh05j9wxzqkavnqvy9gx6y6ml4-lcms2-2.9/lib -L/nix/store/5fh060485p39dbk0rczsall9zzk7r1pn-exempi-2.5.1/lib -Wl,-rpath,/nix/store/5fh060485p39dbk0rczsall9zzk7r1pn-exempi-2.5.1/lib -L/nix/store/ivw83xxxsjgjj4scc61ygyshsgasm9ki-libjpeg-turbo-2.0.3/lib -Wl,-rpath,/nix/store/ivw83xxxsjgjj4scc61ygyshsgasm9ki-libjpeg-turbo-2.0.3/lib -L/nix/store/wss7nsb1awi109755iv29xjli6p6brzj-libX11-1.6.8/lib -Wl,-rpath,/nix/store/wss7nsb1awi109755iv29xjli6p6brzj-libX11-1.6.8/lib -L/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -Wl,-rpath,/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -L/nix/store/35smc2mpv0xadyn9y9yr4ihfma30gkya-gdk-pixbuf-2.40.0/lib -Wl,-rpath,/nix/store/35smc2mpv0xadyn9y9yr4ihfma30gkya-gdk-pixbuf-2.40.0/lib -L/nix/store/7q82r3zxxl0clrvy5dnm5mwljcbqisag-gtk+3-3.24.14/lib -Wl,-rpath,/nix/store/7q82r3zxxl0clrvy5dnm5mwljcbqisag-gtk+3-3.24.14/lib -L/nix/store/hyd895ld9r2wqhirj4zdhlkm8p58mchc-atk-2.34.1/lib -Wl,-rpath,/nix/store/hyd895ld9r2wqhirj4zdhlkm8p58mchc-atk-2.34.1/lib -L/nix/store/9wq3hiijapija6y1dk3fkq4k5k18qkll-cairo-1.16.0/lib -Wl,-rpath,/nix/store/9wq3hiijapija6y1dk3fkq4k5k18qkll-cairo-1.16.0/lib -L/nix/store/20qh1hk2wr5gi44mngvxc5q0s4jdgzw3-pango-1.44.7/lib -Wl,-rpath,/nix/store/20qh1hk2wr5gi44mngvxc5q0s4jdgzw3-pango-1.44.7/lib -L/nix/store/m28y4nhxn14j6avz5z41xv0d2pvgnpc4-harfbuzz-2.6.4/lib -Wl,-rpath,/nix/store/m28y4nhxn14j6avz5z41xv0d2pvgnpc4-harfbuzz-2.6.4/lib -L/nix/store/2id61aga5mfagr0rqhkk4fr45qdvi8q4-gobject-introspection-1.62.0/lib -Wl,-rpath,/nix/store/2id61aga5mfagr0rqhkk4fr45qdvi8q4-gobject-introspection-1.62.0/lib -L/nix/store/0c1bjrxz7hq81d69bbcngdf9m7jxngc9-libpeas-1.24.1//lib -Wl,-rpath,/nix/store/0c1bjrxz7hq81d69bbcngdf9m7jxngc9-libpeas-1.24.1//lib -L/nix/store/gbxj5zldh47g0rk8k68k1drydby9j9pw-libexif-0.6.21/lib -Wl,-rpath,/nix/store/gbxj5zldh47g0rk8k68k1drydby9j9pw-libexif-0.6.21/lib -L/nix/store/8rs3wbjh05j9wxzqkavnqvy9gx6y6ml4-lcms2-2.9/lib -Wl,-rpath,/nix/store/8rs3wbjh05j9wxzqkavnqvy9gx6y6ml4-lcms2-2.9/lib -L/nix/store/5fh060485p39dbk0rczsall9zzk7r1pn-exempi-2.5.1/lib -Wl,-rpath,/nix/store/5fh060485p39dbk0rczsall9zzk7r1pn-exempi-2.5.1/lib -L/nix/store/kssd9y075mfiqi3zv1mwn1gs08x2h1c4-librsvg-2.46.4/lib -Wl,-rpath,/nix/store/kssd9y075mfiqi3zv1mwn1gs08x2h1c4-librsvg-2.46.4/lib -L/nix/store/0b05x0r4v3mp7yvzba0qgqkrl1hmvvja-gnome-desktop-3.34.4/lib -Wl,-rpath,/nix/store/0b05x0r4v3mp7yvzba0qgqkrl1hmvvja-gnome-desktop-3.34.4/lib -L/nix/store/ivw83xxxsjgjj4scc61ygyshsgasm9ki-libjpeg-turbo-2.0.3/lib -Wl,-rpath,/nix/store/ivw83xxxsjgjj4scc61ygyshsgasm9ki-libjpeg-turbo-2.0.3/lib -L/nix/store/wss7nsb1awi109755iv29xjli6p6brzj-libX11-1.6.8/lib -Wl,-rpath,/nix/store/wss7nsb1awi109755iv29xjli6p6brzj-libX11-1.6.8/lib -leog -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lgdk_pixbuf-2.0 -lgtk-3 -lgdk-3 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lpeas-1.0 -lgmodule-2.0 -lgirepository-1.0 -lexif -llcms2 -lexempi -lrsvg-2 -lm -lgnome-desktop-3 -lpeas-gtk-1.0 -lz -ljpeg -lX11 -L/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -lgio-2.0 -lgobject-2.0 -Wl,--export-dynamic -lgmodule-2.0 -pthread -lglib-2.0
```

### `Gd-1.0.gir`

```
g-ir-scanner: link: gcc -o /build/gnome-documents-3.34.0/build/tmp-introspecthd1f250r/Gd-1.0 /build/gnome-documents-3.34.0/build/tmp-introspecthd1f250r/Gd-1.0.o -L. -Wl,-rpath,. -Wl,--no-as-needed -L/build/gnome-documents-3.34.0/build/subprojects/libgd/libgd -Wl,-rpath,/build/gnome-documents-3.34.0/build/subprojects/libgd/libgd -L/nix/store/9wq3hiijapija6y1dk3fkq4k5k18qkll-cairo-1.16.0/lib -Wl,-rpath,/nix/store/9wq3hiijapija6y1dk3fkq4k5k18qkll-cairo-1.16.0/lib -L/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -Wl,-rpath,/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -L/nix/store/7q82r3zxxl0clrvy5dnm5mwljcbqisag-gtk+3-3.24.14/lib -Wl,-rpath,/nix/store/7q82r3zxxl0clrvy5dnm5mwljcbqisag-gtk+3-3.24.14/lib -L/nix/store/hyd895ld9r2wqhirj4zdhlkm8p58mchc-atk-2.34.1/lib -Wl,-rpath,/nix/store/hyd895ld9r2wqhirj4zdhlkm8p58mchc-atk-2.34.1/lib -L/nix/store/35smc2mpv0xadyn9y9yr4ihfma30gkya-gdk-pixbuf-2.40.0/lib -Wl,-rpath,/nix/store/35smc2mpv0xadyn9y9yr4ihfma30gkya-gdk-pixbuf-2.40.0/lib -L/nix/store/20qh1hk2wr5gi44mngvxc5q0s4jdgzw3-pango-1.44.7/lib -Wl,-rpath,/nix/store/20qh1hk2wr5gi44mngvxc5q0s4jdgzw3-pango-1.44.7/lib -L/nix/store/m28y4nhxn14j6avz5z41xv0d2pvgnpc4-harfbuzz-2.6.4/lib -Wl,-rpath,/nix/store/m28y4nhxn14j6avz5z41xv0d2pvgnpc4-harfbuzz-2.6.4/lib -lgd -lgtk-3 -lgdk-3 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lm -L/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -lgio-2.0 -lgobject-2.0 -Wl,--export-dynamic -lgmodule-2.0 -pthread -lglib-2.0
```

### `GdPrivate-1.0.gir`

```
g-ir-scanner: link: gcc -o /build/gnome-documents-3.34.0/build/tmp-introspect3qupc_73/GdPrivate-1.0 /build/gnome-documents-3.34.0/build/tmp-introspect3qupc_73/GdPrivate-1.0.o -L. -Wl,-rpath,. -Wl,--no-as-needed -L/build/gnome-documents-3.34.0/build/src -Wl,-rpath,/build/gnome-documents-3.34.0/build/src -L/build/gnome-documents-3.34.0/build/subprojects/libgd/libgd -Wl,-rpath,/build/gnome-documents-3.34.0/build/subprojects/libgd/libgd -L/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -Wl,-rpath,/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -L/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -Wl,-rpath,/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -L/nix/store/d75png4mifc827gd9wnkmc7nv8fbxjw1-gjs-1.58.5/lib -Wl,-rpath,/nix/store/d75png4mifc827gd9wnkmc7nv8fbxjw1-gjs-1.58.5/lib -L/nix/store/9wq3hiijapija6y1dk3fkq4k5k18qkll-cairo-1.16.0/lib -Wl,-rpath,/nix/store/9wq3hiijapija6y1dk3fkq4k5k18qkll-cairo-1.16.0/lib -L/nix/store/7q82r3zxxl0clrvy5dnm5mwljcbqisag-gtk+3-3.24.14/lib -Wl,-rpath,/nix/store/7q82r3zxxl0clrvy5dnm5mwljcbqisag-gtk+3-3.24.14/lib -L/nix/store/hyd895ld9r2wqhirj4zdhlkm8p58mchc-atk-2.34.1/lib -Wl,-rpath,/nix/store/hyd895ld9r2wqhirj4zdhlkm8p58mchc-atk-2.34.1/lib -L/nix/store/35smc2mpv0xadyn9y9yr4ihfma30gkya-gdk-pixbuf-2.40.0/lib -Wl,-rpath,/nix/store/35smc2mpv0xadyn9y9yr4ihfma30gkya-gdk-pixbuf-2.40.0/lib -L/nix/store/20qh1hk2wr5gi44mngvxc5q0s4jdgzw3-pango-1.44.7/lib -Wl,-rpath,/nix/store/20qh1hk2wr5gi44mngvxc5q0s4jdgzw3-pango-1.44.7/lib -L/nix/store/m28y4nhxn14j6avz5z41xv0d2pvgnpc4-harfbuzz-2.6.4/lib -Wl,-rpath,/nix/store/m28y4nhxn14j6avz5z41xv0d2pvgnpc4-harfbuzz-2.6.4/lib -L/nix/store/8753x9sbhjiq6iwmc2a8zfqpm403z53l-evince-3.34.2/lib -Wl,-rpath,/nix/store/8753x9sbhjiq6iwmc2a8zfqpm403z53l-evince-3.34.2/lib -L/nix/store/0b05x0r4v3mp7yvzba0qgqkrl1hmvvja-gnome-desktop-3.34.4/lib -Wl,-rpath,/nix/store/0b05x0r4v3mp7yvzba0qgqkrl1hmvvja-gnome-desktop-3.34.4/lib -L/nix/store/2id61aga5mfagr0rqhkk4fr45qdvi8q4-gobject-introspection-1.62.0/lib -Wl,-rpath,/nix/store/2id61aga5mfagr0rqhkk4fr45qdvi8q4-gobject-introspection-1.62.0/lib -L/nix/store/bqnnbc5sc83ia4fcbvdwscr17shgmxpq-libsoup-2.68.4/lib -Wl,-rpath,/nix/store/bqnnbc5sc83ia4fcbvdwscr17shgmxpq-libsoup-2.68.4/lib -L/nix/store/8pibdgxz7idcfsbrwjr7gq83d94sqqkd-tracker-2.3.2/lib -Wl,-rpath,/nix/store/8pibdgxz7idcfsbrwjr7gq83d94sqqkd-tracker-2.3.2/lib -L/nix/store/bah6xrxcy0y35v3qs7xkjf8pzskg6w83-webkitgtk-2.26.4/lib -Wl,-rpath,/nix/store/bah6xrxcy0y35v3qs7xkjf8pzskg6w83-webkitgtk-2.26.4/lib -lgdprivate-1.0 -lgjs -lgio-2.0 -lgobject-2.0 -lglib-2.0 -levdocument3 -lgtk-3 -lgdk-3 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -levview3 -lgthread-2.0 -lgnome-desktop-3 -lgirepository-1.0 -lsoup-2.4 -ltracker-control-2.0 -ltracker-sparql-2.0 -lgmodule-2.0 -lwebkit2gtk-4.0 -ljavascriptcoregtk-4.0 -lm -L/nix/store/rfam987f0sicj5sg80vskqnp8l8pciyp-glib-2.62.5/lib -lgio-2.0 -lgobject-2.0 -Wl,--export-dynamic -lgmodule-2.0 -pthread -lglib-2.0
```
