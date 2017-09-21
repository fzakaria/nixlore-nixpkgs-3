From: "Michal Rus" <m@michalrus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use patchelfUnstable in chromium/plugins.nix
Date: Thu, 21 Sep 2017 12:30:16 +0000
Message-ID: <29640.patch.70836aebb649@nixpkgs.nixlore.dev>
In-Reply-To: <29640@nixpkgs.nixlore.dev>
References: <29640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29640/commits/70836aebb6492e31e6761b10dd117f32deba0b58
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Kind of) solves #22333
---
 .../networking/browsers/chromium/plugins.nix           | 10 +++++++++-
 pkgs/development/tools/misc/patchelf/unstable.nix      |  6 +++---
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/plugins.nix b/pkgs/applications/networking/browsers/chromium/plugins.nix
index 2bc818695306..fc6146d780c0 100644
--- a/pkgs/applications/networking/browsers/chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/chromium/plugins.nix
@@ -1,6 +1,10 @@
 { stdenv
 , jshon
+, glib
+, nspr
+, nss
 , fetchzip
+, patchelfUnstable
 , enablePepperFlash ? false
 , enableWideVine ? false
 
@@ -45,6 +49,8 @@ let
 
     src = upstream-info.binary;
 
+    nativeBuildInputs = [ patchelfUnstable ];
+
     phases = [ "unpackPhase" "patchPhase" "installPhase" "checkPhase" ];
 
     unpackCmd = let
@@ -66,7 +72,7 @@ let
     patchPhase = ''
       for sofile in libwidevinecdm.so libwidevinecdmadapter.so; do
         chmod +x "$sofile"
-        patchelf --set-rpath "${mkrpath [ stdenv.cc.cc ]}" "$sofile"
+        patchelf --set-rpath "${mkrpath [ stdenv.cc.cc glib nspr nss ]}" "$sofile"
       done
 
       patchelf --set-rpath "$out/lib:${mkrpath [ stdenv.cc.cc ]}" \
@@ -103,6 +109,8 @@ let
       stripRoot = false;
     };
 
+    nativeBuildInputs = [ patchelfUnstable ];
+
     patchPhase = ''
       chmod +x libpepflashplayer.so
       patchelf --set-rpath "${mkrpath [ stdenv.cc.cc ]}" libpepflashplayer.so
diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
index 2443c2804435..634143c00b4c 100644
--- a/pkgs/development/tools/misc/patchelf/unstable.nix
+++ b/pkgs/development/tools/misc/patchelf/unstable.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchFromGitHub, autoreconfHook }:
 
 stdenv.mkDerivation rec {
-  name = "patchelf-0.10-pre-20160920";
+  name = "patchelf-0.10-pre-20170217";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "patchelf";
-    rev = "327d80443672c397970738f9e216a7e86cbf3ad7";
-    sha256 = "0nghzywda4jrj70gvn4dnrzasafgdp0basj04wfir1smvsi047zr";
+    rev = "c1f89c077e44a495c62ed0dcfaeca21510df93ef";
+    sha256 = "07vx75f2r1bh58qj4b6bl27v39srs2rfr1jrif7syspfhkn4qzw4";
   };
 
   setupHook = [ ./setup-hook.sh ];
