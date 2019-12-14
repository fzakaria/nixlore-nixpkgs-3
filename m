From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] farstream: remove python2 dependency
Date: Sat, 14 Dec 2019 22:20:24 +0000
Message-ID: <75668.patch.9c18e1fbe712@nixpkgs.nixlore.dev>
In-Reply-To: <75668@nixpkgs.nixlore.dev>
References: <75668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75668/commits/9c18e1fbe712f5abd4602813f57d6c52a77942be
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was never used in the recent history.
---
 .../libraries/farstream/default.nix           | 20 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/farstream/default.nix b/pkgs/development/libraries/farstream/default.nix
index 952c85ccdac6..763caa811e34 100644
--- a/pkgs/development/libraries/farstream/default.nix
+++ b/pkgs/development/libraries/farstream/default.nix
@@ -1,11 +1,11 @@
 { stdenv
 , fetchurl
+, fetchpatch
 , libnice
 , pkgconfig
-, pythonPackages
+, autoreconfHook
 , gstreamer
 , gst-plugins-base
-, gst-python
 , gupnp-igd
 , gobject-introspection
 , gst-plugins-good
@@ -13,9 +13,7 @@
 , gst-libav
 }:
 
-let
-  inherit (pythonPackages) python pygobject2;
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "farstream-0.2.8";
 
   outputs = [ "out" "dev" ];
@@ -25,23 +23,29 @@ in stdenv.mkDerivation rec {
     sha256 = "0249ncd20x5mf884fd8bw75c3118b9fdml837v4fib349xmrqfrb";
   };
 
+  patches = [
+    # Python has not been used for ages
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/farstream/farstream/commit/73891c28fa27d5e65a71762e826f13747d743588.patch";
+      sha256 = "19pw1m8xhxyf5yhl6k898w240ra2k0m28gfv858x70c4wl786lrn";
+    })
+  ];
+
   buildInputs = [
     libnice
-    python
-    pygobject2
     gupnp-igd
     libnice
   ];
 
   nativeBuildInputs = [
     pkgconfig
+    autoreconfHook
     gobject-introspection
   ];
 
   propagatedBuildInputs = [
     gstreamer
     gst-plugins-base
-    gst-python
     gst-plugins-good
     gst-plugins-bad
     gst-libav
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9723662a052d..b9a69a830bae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11133,7 +11133,6 @@ in
     inherit (gst_all_1)
       gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad
       gst-libav;
-    inherit (pythonPackages) gst-python;
   };
 
   fcgi = callPackage ../development/libraries/fcgi { };
