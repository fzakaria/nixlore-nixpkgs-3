From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfmod: init at 0.9.1
Date: Wed, 02 Dec 2015 23:20:41 +0000
Message-ID: <11417.patch.8d4309652a3a@nixpkgs.nixlore.dev>
In-Reply-To: <11417@nixpkgs.nixlore.dev>
References: <11417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11417/commits/8d4309652a3ac23cb4297b0033e80456006b3b40
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfmod/default.nix    | 62 ++++++++++++++++++++
 pkgs/development/libraries/hyena/default.nix | 50 ++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 ++
 3 files changed, 116 insertions(+)
 create mode 100644 pkgs/applications/misc/pdfmod/default.nix
 create mode 100644 pkgs/development/libraries/hyena/default.nix

diff --git a/pkgs/applications/misc/pdfmod/default.nix b/pkgs/applications/misc/pdfmod/default.nix
new file mode 100644
index 000000000000..5d1ab7683aef
--- /dev/null
+++ b/pkgs/applications/misc/pdfmod/default.nix
@@ -0,0 +1,62 @@
+{ stdenv
+, fetchurl
+, fetchpatch
+, pkgconfig
+, gnome_doc_utils
+, intltool
+, mono
+, gtk-sharp
+, gnome-sharp
+, hyena
+, which
+, makeWrapper
+, glib
+, gnome
+, gnome3
+, poppler
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  name = "pdfmod-${version}";
+  version = "0.9.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/pdfmod/0.9/pdfmod-${version}.tar.bz2";
+    sha256 = "eb7c987514a053106ddf03f26544766c751c801d87762909b36415d46bc425c9";
+  };
+
+  patches = [ (fetchpatch {
+    url = "https://raw.githubusercontent.com/City-busz/Arch-Linux-Repository/master/gnome/pdfmod/pdfmod/pdfmod-mono-2.10.patch";
+    sha256 = "0fpz9ifr6476lqhd5rkb94dm68vlrwdq5w1aaxzgyjgdax9hxx81";
+  }) ];
+
+  buildInputs = [ pkgconfig gnome_doc_utils intltool mono gtk-sharp gnome-sharp hyena which makeWrapper wrapGAppsHook ];
+
+  preConfigure = ''
+    substituteInPlace configure --replace gmcs mcs
+    substituteInPlace lib/poppler-sharp/poppler-sharp/poppler-sharp.dll.config --replace libpoppler-glib.so.4 libpoppler-glib.so
+  '';
+
+  postInstall = ''
+    makeWrapper "${mono}/bin/mono" "$out/bin/pdfmod" \
+      --add-flags "$out/lib/pdfmod/PdfMod.exe" \
+      --prefix MONO_GAC_PREFIX : ${gtk-sharp} \
+      --prefix MONO_GAC_PREFIX : ${gnome-sharp} \
+      --prefix LD_LIBRARY_PATH : ${glib}/lib \
+      --prefix LD_LIBRARY_PATH : ${gtk-sharp}/lib \
+      --prefix LD_LIBRARY_PATH : ${gnome-sharp}/lib \
+      --prefix LD_LIBRARY_PATH : ${gtk-sharp.gtk}/lib \
+      --prefix LD_LIBRARY_PATH : ${gnome3.gconf}/lib \
+      --prefix LD_LIBRARY_PATH : ${poppler}/lib
+  '';
+
+  dontStrip = true;
+
+  meta = with stdenv.lib; {
+    homepage = "https://wiki.gnome.org/Apps/PdfMod";
+    description = "A simple application for modifying PDF documents";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ obadz ];
+  };
+}
diff --git a/pkgs/development/libraries/hyena/default.nix b/pkgs/development/libraries/hyena/default.nix
new file mode 100644
index 000000000000..4870b5acf980
--- /dev/null
+++ b/pkgs/development/libraries/hyena/default.nix
@@ -0,0 +1,50 @@
+{ stdenv
+, fetchurl
+, pkgconfig
+, mono
+, gtk-sharp
+, monoDLLFixer
+}:
+
+stdenv.mkDerivation rec {
+  name = "hyena-${version}";
+  version = "0.5";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/hyena/${version}/hyena-${version}.tar.bz2" ;
+    sha256 = "eb7154a42b6529bb9746c39272719f3168d6363ed4bad305a916ed7d90bc8de9";
+  };
+
+  buildInputs = [
+    pkgconfig
+    mono
+    gtk-sharp
+  ];
+
+  postPatch = ''
+    patchShebangs build/dll-map-makefile-verifier
+    patchShebangs build/private-icon-theme-installer
+    find -name Makefile.in | xargs -n 1 -d '\n' sed -e 's/^dnl/#/' -i 
+  '';
+
+  preConfigure = ''
+    substituteInPlace configure --replace gmcs mcs
+  '';
+
+  dontStrip = true;
+
+  inherit monoDLLFixer;
+
+  meta = with stdenv.lib; {
+    homepage = https://wiki.gnome.org/Hyena;
+    description = "Hyena is a C# library which contains a hodge-podge of random stuff";
+    longDescription = ''
+      Hyena is a C# library used to make awesome applications. It contains a lot of random things,
+      including useful data structures, a Sqlite-based db layer, cool widgets, a JSON library,
+      a smart job/task scheduler, a user-query/search parser, and much more. It's particularly
+      useful for Gtk# applications, though only the Hyena.Gui assembly requires Gtk#.
+    '';
+    platforms = platforms.all;
+    maintainers = with maintainers; [ obadz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 986004c56422..d7337e5a0847 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2677,6 +2677,8 @@ let
 
   pdfjam = callPackage ../tools/typesetting/pdfjam { };
 
+  pdfmod = callPackage ../applications/misc/pdfmod { };
+
   jbig2enc = callPackage ../tools/graphics/jbig2enc { };
 
   pdfread = callPackage ../tools/graphics/pdfread { };
@@ -6730,6 +6732,8 @@ let
 
   hydraAntLogger = callPackage ../development/libraries/java/hydra-ant-logger { };
 
+  hyena = callPackage ../development/libraries/hyena { };
+
   icu = callPackage ../development/libraries/icu { };
 
   id3lib = callPackage ../development/libraries/id3lib { };
