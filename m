From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] poppler_utils: move to poppler.biin
Date: Sun, 29 Apr 2018 20:12:45 +0000
Message-ID: <39683.patch.68a7495d3487@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683/commits/68a7495d3487d69417a83088454e5da6f480c643
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poppler/default.nix | 9 ++++-----
 pkgs/top-level/aliases.nix                     | 1 +
 pkgs/top-level/all-packages.nix                | 4 ----
 3 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 11dd8ec32910..addda1a4f23c 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -3,8 +3,7 @@
 , withData ? true, poppler_data
 , qt5Support ? false, qtbase ? null
 , introspectionSupport ? false, gobjectIntrospection ? null
-, utils ? false
-, minimal ? false, suffix ? "glib"
+, minimal ? false
 }:
 
 let # beware: updates often break cups-filters build
@@ -12,14 +11,14 @@ let # beware: updates often break cups-filters build
   mkFlag = optset: flag: "-DENABLE_${flag}=${if optset then "on" else "off"}";
 in
 stdenv.mkDerivation rec {
-  name = "poppler-${suffix}-${version}";
+  name = "poppler-${version}";
 
   src = fetchurl {
     url = "${meta.homepage}/poppler-${version}.tar.xz";
     sha256 = "04d1z1ygyb3llzc6s6c99wxafvljj2sc5b76djif34f7mzfqmk17";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "bin" ];
 
   buildInputs = [ libiconv libintl ] ++ lib.optional withData poppler_data;
 
@@ -40,7 +39,7 @@ stdenv.mkDerivation rec {
     (mkFlag (!minimal) "GLIB")
     (mkFlag (!minimal) "CPP")
     (mkFlag (!minimal) "LIBCURL")
-    (mkFlag utils "UTILS")
+    "-DENABLE_UTILS=on"
     (mkFlag qt5Support "QT5")
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index df3b58888e93..77169b0779e7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -167,6 +167,7 @@ mapAliases (rec {
   pidginwindowmerge = pidgin-window-merge; # added 2018-01-08
   postage = pgmanage; # added 2017-11-03
   poppler_qt5 = libsForQt5.poppler;  # added 2015-12-19
+  poppler_utils = poppler.bin; # added 2018-04-25
   PPSSPP = ppsspp; # added 2017-10-01
   prometheus-statsd-bridge = prometheus-statsd-exporter;  # added 2017-08-27
   qca-qt5 = libsForQt5.qca-qt5;  # added 2015-12-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61fc169e70e4..a6f1f8c4f8dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10997,13 +10997,10 @@ with pkgs;
 
   poppler_min = poppler.override { # TODO: maybe reduce even more
     minimal = true;
-    suffix = "min";
   };
 
   poppler_qt4 = callPackage ../development/libraries/poppler/qt4.nix { };
 
-  poppler_utils = poppler.override { suffix = "utils"; utils = true; };
-
   popt = callPackage ../development/libraries/popt { };
 
   portaudio = callPackage ../development/libraries/portaudio {
@@ -11227,7 +11224,6 @@ with pkgs;
     poppler = callPackage ../development/libraries/poppler {
       lcms = lcms2;
       qt5Support = true;
-      suffix = "qt5";
     };
 
     qca-qt5 = callPackage ../development/libraries/qca-qt5 { };
