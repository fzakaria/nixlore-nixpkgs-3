From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.43.0 -> 1.44.5
Date: Thu, 01 Aug 2019 19:05:05 +0000
Message-ID: <65670.rc309852307@nixpkgs.nixlore.dev>
In-Reply-To: <65670.patch.3814fce3ff07@nixpkgs.nixlore.dev>
References: <65670@nixpkgs.nixlore.dev> <65670.patch.3814fce3ff07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65670#discussion_r309852307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -36,18 +36,11 @@ in stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ cairo glib libintl ] ++

We should propagate harfbuzz now:

```patch
diff --git a/nix/store/5hir1kacfrjwnpmp95dqqfy2p3cjhbsp-pango-1.43.0-dev/lib/pkgconfig/pango.pc b/nix/store/hr8vpa3lk9bsnl7jbrg4d1k1wly39q06-pango-1.44.1-dev/lib/pkgconfig/pango.pc
index 8906fe626f7..187c314b5c0 100644
--- a/nix/store/5hir1kacfrjwnpmp95dqqfy2p3cjhbsp-pango-1.43.0-dev/lib/pkgconfig/pango.pc
+++ b/nix/store/hr8vpa3lk9bsnl7jbrg4d1k1wly39q06-pango-1.44.1-dev/lib/pkgconfig/pango.pc
@@ -1,12 +1,12 @@
-prefix=/nix/store/nlb0l7ph6rxdr866nidl5n5091nj5v58-pango-1.43.0
+prefix=/nix/store/xmkpqs0gmayd29nqbd1nf9nnxlcn2w7g-pango-1.44.1
 libdir=${prefix}/lib
-includedir=/nix/store/5hir1kacfrjwnpmp95dqqfy2p3cjhbsp-pango-1.43.0-dev/include
+includedir=/nix/store/hr8vpa3lk9bsnl7jbrg4d1k1wly39q06-pango-1.44.1-dev/include
 
 Name: Pango
 Description: Internationalized text handling
-Version: 1.43.0
-Requires: gobject-2.0 >=  2.38.0
-Requires.private: glib-2.0 >=  2.38.0, fribidi >=  0.19.7, harfbuzz >=  1.4.2, fontconfig >=  2.11.91, freetype2, xrender, xft >=  2.0.0, cairo >=  1.12.10
+Version: 1.44.1
+Requires: gobject-2.0 >=  2.59.2, harfbuzz >=  2.0.0
+Requires.private: glib-2.0 >=  2.59.2, fribidi >=  0.19.7, fontconfig >=  2.11.91, freetype2, xrender, xft >=  2.0.0, cairo >=  1.12.10
 Libs: -L${libdir} -lpango-1.0
 Libs.private: -lm
 Cflags: -I${includedir}/pango-1.0
```


```suggestion
  propagatedBuildInputs = [ cairo glib libintl harfbuzz ] ++
```
