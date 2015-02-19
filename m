From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] itk: 4.0.0 -> 4.7.1
Date: Thu, 19 Feb 2015 23:24:54 +0000
Message-ID: <6465.patch.1c4eec8552d7@nixpkgs.nixlore.dev>
In-Reply-To: <6465@nixpkgs.nixlore.dev>
References: <6465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6465/commits/1c4eec8552d737f028255cfb4e6015c7c380da43
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                        |  1 +
 pkgs/development/libraries/itk/default.nix | 10 ++++++----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 89ab1f5c3cfe..dc97f7e456a9 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -27,6 +27,7 @@
   aycanirican = "Aycan iRiCAN <iricanaycan@gmail.com>";
   balajisivaraman = "Balaji Sivaraman<sivaraman.balaji@gmail.com>";
   bbenoist = "Baptist BENOIST <return_0@live.com>";
+  bcdarwin = "Ben Darwin <bcdarwin@gmail.com>";
   bdimcheff = "Brandon Dimcheff <brandon@dimcheff.com>";
   bennofs = "Benno Fünfstück <benno.fuenfstueck@gmail.com>";
   benley = "Benjamin Staffin <benley@gmail.com>";
diff --git a/pkgs/development/libraries/itk/default.nix b/pkgs/development/libraries/itk/default.nix
index 7b4e3834af76..79642df144aa 100644
--- a/pkgs/development/libraries/itk/default.nix
+++ b/pkgs/development/libraries/itk/default.nix
@@ -1,11 +1,13 @@
 {stdenv, fetchurl, cmake, libX11, libuuid, xz}:
 
+#TODO let version = 4.7.1 in
+
 stdenv.mkDerivation rec {
-  name = "itk-4.0.0";
+  name = "itk-4.7.1";
 
   src = fetchurl {
-    url = mirror://sourceforge/itk/InsightToolkit-4.0.0.tar.xz;
-    sha256 = "05z49sw612cbyiaghcsda0xylrkf06jh81ql79si5632w1hpgbd9";
+    url = mirror://sourceforge/itk/InsightToolkit-4.7.1.tar.xz;
+    sha256 = "9f7b45ec57e01ca9ad89a05411752914f810fd70b7038fc48abd59e3ec13c6ee";
   };
 
   cmakeFlags = [
@@ -24,7 +26,7 @@ stdenv.mkDerivation rec {
     description = "Insight Segmentation and Registration Toolkit";
     homepage = http://www.itk.org/;
     license = stdenv.lib.licenses.asl20;
-    maintainers = with stdenv.lib.maintainers; [viric];
+    maintainers = with stdenv.lib.maintainers; [viric bcdarwin];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
