From: "Maurizio Di Pietro" <dc1mdp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chase: cleaned up package as suggested by joachifm
Date: Mon, 02 Jan 2017 17:06:29 +0000
Message-ID: <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
In-Reply-To: <21590@nixpkgs.nixlore.dev>
References: <21590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21590/commits/68a6c47c099817c8066c49cba556174dbebd9598
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                 |  1 +
 pkgs/tools/system/chase/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix     |  4 +---
 3 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0306d6802bf9..194d71adb714 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -285,6 +285,7 @@
   mboes = "Mathieu Boespflug <mboes@tweag.net>";
   mcmtroffaes = "Matthias C. M. Troffaes <matthias.troffaes@gmail.com>";
   mdaiter = "Matthew S. Daiter <mdaiter8121@gmail.com>";
+  mdipietro = "Maurizio Di Pietro <dc1mdp@gmail.com>";
   meditans = "Carlo Nucera <meditans@gmail.com>";
   meisternu = "Matt Miemiec <meister@krutt.org>";
   mguentner = "Maximilian Güntner <code@klandest.in>";
diff --git a/pkgs/tools/system/chase/default.nix b/pkgs/tools/system/chase/default.nix
index 0085565fec7d..ca253ada928c 100644
--- a/pkgs/tools/system/chase/default.nix
+++ b/pkgs/tools/system/chase/default.nix
@@ -1,11 +1,11 @@
-{ stdenv, fetchurl ,pkgconfig, libatomic_ops , boehmgc , ... }:
+{ stdenv, fetchurl ,pkgconfig, libatomic_ops , boehmgc }:
 
 stdenv.mkDerivation rec {
-  name = "chase_0.5.2.orig";
+  name = "chase_0.5.2";
 
   buildInputs = [ pkgconfig libatomic_ops boehmgc ] ;
   src = fetchurl {
-    url = "http://ftp.stw-bonn.de/debian/pool/main/c/chase/${name}.tar.gz";
+    url = "mirror://debian/pool/main/c/chase/${name}.orig.tar.gz";
     sha256 = "68d95c2d4dc45553b75790fcea4413b7204a2618dff148116ca9bdb0310d737f";
   };
 
@@ -16,11 +16,11 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Follow a symlink and print out its target file";
     longDescription = ''
-      A commandline program that chases symbolic filesystems links to the original file
+    A commandline program that chases symbolic filesystems links to the original file
     '';
     homepage = "https://qa.debian.org/developer.php?login=rotty%40debian.org";
     license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = [ "Maurizio Di Pietro" ];
+    maintainers = [ stdenv.lib.maintainers.mdipietro ];
     platforms = stdenv.lib.platforms.all;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5609e5c931f1..63f807192651 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4359,9 +4359,7 @@ in
 
   which = callPackage ../tools/system/which { };
 
-  chase = callPackage ../tools/system/chase {
-    inherit boehmgc;
-  };
+  chase = callPackage ../tools/system/chase { };
 
   wicd = callPackage ../tools/networking/wicd { };
 
