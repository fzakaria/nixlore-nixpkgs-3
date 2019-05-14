From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] vapoursynth: restructure plugins by adding vapoursynthPlugins
Date: Tue, 14 May 2019 23:19:56 +0000
Message-ID: <61524.patch.c6fc4c277809@nixpkgs.nixlore.dev>
In-Reply-To: <61524@nixpkgs.nixlore.dev>
References: <61524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61524/commits/c6fc4c2778099e3d05739756d13d963c0b66937c
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/vapoursynth-mvtools/default.nix | 30 -------------------
 .../libraries/vapoursynth/default.nix         |  6 +++-
 .../libraries/vapoursynth/plugins/default.nix |  5 ++++
 .../vapoursynth/plugins/mvtools/default.nix   | 30 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 6 files changed, 42 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/libraries/vapoursynth-mvtools/default.nix
 create mode 100644 pkgs/development/libraries/vapoursynth/plugins/default.nix
 create mode 100644 pkgs/development/libraries/vapoursynth/plugins/mvtools/default.nix

diff --git a/pkgs/development/libraries/vapoursynth-mvtools/default.nix b/pkgs/development/libraries/vapoursynth-mvtools/default.nix
deleted file mode 100644
index abdf9fbeed3c..000000000000
--- a/pkgs/development/libraries/vapoursynth-mvtools/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook,
-  vapoursynth, nasm, fftwFloat
-}:
-
-stdenv.mkDerivation rec {
-  name = "vapoursynth-mvtools-${version}";
-  version = "21";
-
-  src = fetchFromGitHub {
-    owner  = "dubhater";
-    repo   = "vapoursynth-mvtools";
-    rev    = "v${version}";
-    sha256 = "0vjxpp4jmmjhcp8z81idsbgq6jyx0l4r4i32b8alnp6c9fahjh6p";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    autoreconfHook
-    nasm vapoursynth fftwFloat
-  ];
-
-  configureFlags = [ "--libdir=$(out)/lib/vapoursynth" ];
-
-  meta = with stdenv.lib; {
-    description = "A set of filters for motion estimation and compensation";
-    homepage = https://github.com/dubhater/vapoursynth-mvtools;
-    license  = licenses.gpl2;
-    maintainers = with maintainers; [ rnhmjoj ];
-  };
-}
diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
index ab15a6b4f68c..795c2adb69af 100644
--- a/pkgs/development/libraries/vapoursynth/default.nix
+++ b/pkgs/development/libraries/vapoursynth/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, makeWrapper
+{ stdenv, pkgs, fetchFromGitHub, pkgconfig, autoreconfHook, makeWrapper
 , zimg, libass, python3, libiconv
 , ApplicationServices, nasm
 , ocrSupport ?  false, tesseract ? null
@@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
         --prefix PYTHONPATH : $(toPythonPath $python)
   '';
 
+  passthru = {
+    plugins = import ./plugins { inherit pkgs; };
+  };
+
   meta = with stdenv.lib; {
     description = "A video processing framework with the future in mind";
     homepage    = http://www.vapoursynth.com/;
diff --git a/pkgs/development/libraries/vapoursynth/plugins/default.nix b/pkgs/development/libraries/vapoursynth/plugins/default.nix
new file mode 100644
index 000000000000..7207ef4f4eab
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/plugins/default.nix
@@ -0,0 +1,5 @@
+{ pkgs }:
+
+{
+  mvtools = pkgs.callPackage ./mvtools { };
+}
diff --git a/pkgs/development/libraries/vapoursynth/plugins/mvtools/default.nix b/pkgs/development/libraries/vapoursynth/plugins/mvtools/default.nix
new file mode 100644
index 000000000000..abdf9fbeed3c
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/plugins/mvtools/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook,
+  vapoursynth, nasm, fftwFloat
+}:
+
+stdenv.mkDerivation rec {
+  name = "vapoursynth-mvtools-${version}";
+  version = "21";
+
+  src = fetchFromGitHub {
+    owner  = "dubhater";
+    repo   = "vapoursynth-mvtools";
+    rev    = "v${version}";
+    sha256 = "0vjxpp4jmmjhcp8z81idsbgq6jyx0l4r4i32b8alnp6c9fahjh6p";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [
+    autoreconfHook
+    nasm vapoursynth fftwFloat
+  ];
+
+  configureFlags = [ "--libdir=$(out)/lib/vapoursynth" ];
+
+  meta = with stdenv.lib; {
+    description = "A set of filters for motion estimation and compensation";
+    homepage = https://github.com/dubhater/vapoursynth-mvtools;
+    license  = licenses.gpl2;
+    maintainers = with maintainers; [ rnhmjoj ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a4bea8b80334..c249bf49ef87 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -338,6 +338,7 @@ mapAliases ({
   ucsFonts = ucs-fonts; # added 2016-07-15
   ultrastardx-beta = ultrastardx; # added 2017-08-12
   usb_modeswitch = usb-modeswitch; # added 2016-05-10
+  vapoursynth-mvtools = vapoursynthPlugins.mvtools; # added 2019-05-14
   vimbWrapper = vimb; # added 2015-01
   vimprobable2Wrapper = vimprobable2; # added 2015-01
   virtviewer = virt-viewer; # added 2015-12-24
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b97691339f2..9afebc375cd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21812,7 +21812,7 @@ in
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
 
-  vapoursynth-mvtools = callPackage ../development/libraries/vapoursynth-mvtools { };
+  vapoursynthPlugins = recurseIntoAttrs vapoursynth.plugins;
 
   vassal = callPackage ../games/vassal { };
 
