From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Wed, 05 Jun 2019 16:39:00 +0000
Message-ID: <62733.rc290831690@nixpkgs.nixlore.dev>
In-Reply-To: <62733.rc290827090@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.rc290827090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r290831690
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -46,24 +53,22 @@ stdenv.mkDerivation rec {
>      # lrelease command:
>      LRELEASECOMMAND = lrelease
>      # qcollectiongenerator command:
> -    #QCOLLECTIONGENERATORCOMMAND = qcollectiongenerator
> +    QCOLLECTIONGENERATORCOMMAND = qhelpgenerator
>  
>      # TikZ documentation default file path:
>      TIKZ_DOCUMENTATION_DEFAULT = @out@/share/doc/texmf/pgf/pgfmanual.pdf.gz

Actually, `qmakeFlags` should be sufficient.

```patch
diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
index 1f3d094e9da..c7cc9d89a4c 100644
--- a/pkgs/applications/graphics/ktikz/default.nix
+++ b/pkgs/applications/graphics/ktikz/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, fetchurl
-, gettext, poppler, qt5 , pkgconfig }:
+, gettext, poppler, qt5, pkgconfig, pgf }:
 
 # Warning: You will also need a working pdflatex installation containing
 # at least auctex and pgf.
@@ -32,43 +32,14 @@
     maintainers = [ maintainers.layus ];
   };
 
-  conf = ''
-    # installation prefix:
-    PREFIX = @out@
+  qmakeFlags = [
+    "DESKTOP_INSTALL_DIR=${placeholder "out"}/share/applications"
+    "MIME_INSTALL_DIR=${placeholder "out"}/share/mime/packages"
+    "QCOLLECTIONGENERATORCOMMAND=qhelpgenerator"
+    "TIKZ_DOCUMENTATION_DEFAULT=${pgf}/share/texmf-nix/doc/generic/pgf/pgfmanual.pdf"
+  ];
 
-    # install desktop file here (*nix only):
-    DESKTOP_INSTALL_DIR = @out@/share/applications
-
-    # install mimetype here:
-    MIME_INSTALL_DIR = @out@/share/mime/packages
-
-    # install doc here:
-    MAN_INSTALL_DIR = @out@/share/man
-
-    CONFIG -= debug
-    CONFIG += release
-
-    # qmake command:
-    QMAKECOMMAND = qmake
-    # lrelease command:
-    LRELEASECOMMAND = lrelease
-    # qcollectiongenerator command:
-    QCOLLECTIONGENERATORCOMMAND = qhelpgenerator
-
-    # TikZ documentation default file path:
-    TIKZ_DOCUMENTATION_DEFAULT = @out@/share/doc/texmf/pgf/pgfmanual.pdf.gz
-  '';
-
-  # 1. Configuration is done by overwriting qtikzconfig.pri
-  postPatch = ''
-    echo "$conf" | sed "s!@out@!$out!g" > qmake/qtikzconfig.pri
-  '';
-
-  configurePhase = ''
-      qmake PREFIX="$out" ./qtikz.pro
-  '';
-
-  nativeBuildInputs = [ pkgconfig qt5.qttools ];
+  nativeBuildInputs = [ pkgconfig qt5.qttools qt5.qmake ];
   buildInputs = [ gettext qt5.full poppler ];
 
   enableParallelBuilding = true;
```
