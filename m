From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/50] gqrx: use a better build of gnuradio as dep
Date: Sun, 05 Apr 2020 21:49:28 +0000
Message-ID: <84401.patch.4c3c85128986@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/4c3c85128986c6104797b8edf01f620b4e6347f9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gqrx/default.nix |  4 ++--
 pkgs/top-level/all-packages.nix          | 10 +++++++++-
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/gqrx/default.nix b/pkgs/applications/radio/gqrx/default.nix
index f1a71804e3ff..d0f3a5fa9171 100644
--- a/pkgs/applications/radio/gqrx/default.nix
+++ b/pkgs/applications/radio/gqrx/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, qtbase, qtsvg, gnuradio, boost, gr-osmosdr
+{ stdenv, fetchFromGitHub, cmake, qtbase, qtsvg, gnuradio, boost
 , mkDerivation
 # drivers (optional):
 , rtl-sdr, hackrf
@@ -20,7 +20,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
-    qtbase qtsvg gnuradio boost gr-osmosdr rtl-sdr hackrf
+    qtbase qtsvg gnuradio boost rtl-sdr hackrf
   ] ++ stdenv.lib.optionals pulseaudioSupport [ libpulseaudio ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bab3726be1d..dbf09c5009fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19335,7 +19335,15 @@ in
 
   gpx = callPackage ../applications/misc/gpx { };
 
-  gqrx = qt5.callPackage ../applications/radio/gqrx { };
+  gqrx = qt5.callPackage ../applications/radio/gqrx {
+    # gqrx expects to find osmosdr
+    gnuradio = (callPackage ../applications/radio/gnuradio/wrapper.nix {
+      plugins = gnuradio3_7.plugins;
+      extraPaths = [ gnuradio3_7.plugins.osmosdr ];
+      unwrapped = gnuradio3_7-no-gui;
+      python = python2;
+    });
+  };
 
   gpx-viewer = callPackage ../applications/misc/gpx-viewer { };
 
