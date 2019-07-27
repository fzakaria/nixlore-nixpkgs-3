From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgdata: add gnome-online-accounts to propagatedBuildInputs
Date: Sat, 27 Jul 2019 00:57:06 +0000
Message-ID: <65442.c515638481@nixpkgs.nixlore.dev>
In-Reply-To: <65442@nixpkgs.nixlore.dev>
References: <65442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65442#issuecomment-515638481
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm suspect that the error
```
meson.build:117:0: ERROR: Could not generate cargs for libgdata:
```

that line being
```meson
gdata = dependency('libgdata')
```

means that I should probably fix something in `libgdata`.

---

It seems the changes in the `.pc` files are pertinent

Here's a diff of the two files
```diff
--- libgdata-old.pc	2019-07-26 20:48:19.032408179 -0400
+++ libgdata-new.pc	2019-07-26 20:48:44.987912414 -0400
@@ -1,13 +1,14 @@
-prefix=/nix/store/hyakiglm5s4xw24jj001yq51pxglbb3q-libgdata-0.17.9
+prefix=/nix/store/mg16sjmcq5k2nbq63ni9q118a7x4hd5v-libgdata-0.17.10
+libdir=${prefix}/lib
+includedir=/nix/store/icz2m06whc3lwlx1pwgbqpqx9p6irky9-libgdata-0.17.10-dev/include
+
 exec_prefix=${prefix}
-libdir=${exec_prefix}/lib
-includedir=${prefix}/include
 goa_enabled=true
 
 Name: libgdata
 Description: GData client library
-Version: 0.17.9
-Requires: gobject-2.0 glib-2.0 >= 2.44.0 gio-2.0 >= 2.44.0 libxml-2.0 libsoup-2.4 >= 2.42.0 json-glib-1.0 >= 0.15 
-Requires.private: gthread-2.0 oauth >= 0.9.4 gcr-base-3 libxml-2.0 goa-1.0 >= 3.8
+Version: 0.17.10
+Requires: gobject-2.0, glib-2.0 >=  2.44.0, gio-2.0 >=  2.44.0, gio-unix-2.0, json-glib-1.0 >=  0.15, libxml-2.0, libsoup-2.4 >=  2.42.0, goa-1.0 >=  3.8
+Requires.private: gthread-2.0, oauth >=  0.9.4, gcr-base-3
 Libs: -L${libdir} -lgdata
 Cflags: -I${includedir}/libgdata
```

It seems at some point goa was intentionally private
* https://gitlab.gnome.org/GNOME/libgdata/commit/b4d828e002adf21a5ef671ec1b62bed2f48382af

I guess this should be done again upstream for the generated `.pc` file with meson.
