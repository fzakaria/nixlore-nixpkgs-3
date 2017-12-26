From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove package arguments
Date: Tue, 26 Dec 2017 13:06:49 +0000
Message-ID: <33074.patch.8d2ff1e8cc46@nixpkgs.nixlore.dev>
In-Reply-To: <33074@nixpkgs.nixlore.dev>
References: <33074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33074/commits/8d2ff1e8cc46dde2357e12ce4fbf85d3e61bfaab
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/qutebrowser/default.nix          | 24 +++++++------------
 pkgs/top-level/all-packages.nix               |  5 +---
 2 files changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 08923bb9fbf1..fb8c16abd532 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -1,19 +1,13 @@
-{ stdenv, lib, fetchurl, fetchzip, buildPythonApplication
-, makeWrapper, wrapGAppsHook, qtbase, pyqt5, jinja2, pygments
-, pyyaml, pypeg2, pyopengl, cssutils, glib_networking, asciidoc
-, docbook_xml_dtd_45, docbook_xsl, libxml2, libxslt, attrs
-, gst-plugins-base ? null
-, gst-plugins-good ? null
-, gst-plugins-bad  ? null
-, gst-plugins-ugly ? null
-, gst-libav        ? null
-, qtwebkit-plugins ? null
+{ stdenv, lib, fetchurl, fetchzip, python3Packages
+, makeWrapper, wrapGAppsHook, qtbase, glib_networking
+, asciidoc, docbook_xml_dtd_45, docbook_xsl, libxml2
+, libxslt, gst_all_1 ? null
 , withPdfReader        ? true
 , withMediaPlayback    ? true
 , withWebEngineDefault ? true
 }:
 
-assert (! withWebEngineDefault) -> qtwebkit-plugins != null;
+assert withMediaPlayback -> gst_all_1 != null;
 
 let
   pdfjs = stdenv.mkDerivation rec {
@@ -32,7 +26,7 @@ let
     '';
   };
 
-in buildPythonApplication rec {
+in python3Packages.buildPythonApplication rec {
   name = "qutebrowser-${version}${versionPostfix}";
   namePrefix = "";
   version = "1.0.4";
@@ -49,17 +43,17 @@ in buildPythonApplication rec {
   buildInputs = [
     qtbase
     glib_networking
-  ] ++ lib.optionals withMediaPlayback [
+  ] ++ lib.optionals withMediaPlayback (with gst_all_1; [
     gst-plugins-base gst-plugins-good
     gst-plugins-bad gst-plugins-ugly gst-libav
-  ] ++ lib.optional (!withWebEngineDefault) qtwebkit-plugins;
+  ]) ++ lib.optional (!withWebEngineDefault) python3Packages.qtwebkit-plugins;
 
   nativeBuildInputs = [
     makeWrapper wrapGAppsHook asciidoc
     docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
   ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3Packages; [
     pyyaml pyqt5 jinja2 pygments
     pypeg2 cssutils pyopengl attrs
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 547e0704d398..f5e3e4bca4ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16618,10 +16618,7 @@ with pkgs;
 
   quodlibet-xine-full = quodlibet-full.override { xineBackend = true; tag = "-xine-full"; };
 
-  qutebrowser = libsForQt5.callPackage ../applications/networking/browsers/qutebrowser {
-    inherit (python3Packages) buildPythonApplication pyqt5 jinja2 pygments pyyaml pypeg2 cssutils pyopengl attrs;
-    inherit (gst_all_1) gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav;
-  };
+  qutebrowser = libsForQt5.callPackage ../applications/networking/browsers/qutebrowser { };
 
   rabbitvcs = callPackage ../applications/version-management/rabbitvcs {};
 
