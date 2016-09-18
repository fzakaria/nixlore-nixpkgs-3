From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ion3: groff -> mandoc & fix build
Date: Sun, 18 Sep 2016 22:47:27 +0000
Message-ID: <18746.patch.58bbdfd6cfa8@nixpkgs.nixlore.dev>
In-Reply-To: <18746@nixpkgs.nixlore.dev>
References: <18746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18746/commits/58bbdfd6cfa8ccbb12ba23d43b4b76e5c247cc66
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/ion-3/default.nix | 13 +++++++++----
 pkgs/top-level/all-packages.nix                     |  2 +-
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/ion-3/default.nix b/pkgs/applications/window-managers/ion-3/default.nix
index f41990730774..0edde15c9033 100644
--- a/pkgs/applications/window-managers/ion-3/default.nix
+++ b/pkgs/applications/window-managers/ion-3/default.nix
@@ -1,16 +1,21 @@
-{ stdenv, fetchurl, xlibsWrapper, lua, gettext, groff }:
+{ stdenv, fetchurl, xlibsWrapper, lua, gettext, mandoc }:
 
 stdenv.mkDerivation {
-  name = "ion-3-20090110";
-  meta = {
+  name = "ion-3-2009-01-10";
+  meta = with stdenv.lib; {
     description = "Tiling tabbed window manager designed with keyboard users in mind";
     homepage = http://modeemi.fi/~tuomov/ion;
+    platforms = platforms.linux;
   };
   src = fetchurl {
     url = http://tuomov.iki.fi/software/dl/ion-3-20090110.tar.gz;
     sha256 = "1nkks5a95986nyfkxvg2rik6zmwx0lh7szd5fji7yizccwzc9xns";
   };
-  buildInputs = [ xlibsWrapper lua gettext groff ];
+  postPatch = ''
+    substituteInPlace man/Makefile \
+      --replace "nroff -man -Tlatin1"  "${mandoc}/bin/mandoc -T man"
+  '';
+  buildInputs = [ xlibsWrapper lua gettext mandoc ];
   buildFlags = "LUA_DIR=${lua} X11_PREFIX=/no-such-path PREFIX=\${out}";
   installFlags = "PREFIX=\${out}";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7287d9ca20f0..bf08a225e38f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13703,7 +13703,7 @@ in
   inspectrum = callPackage ../applications/misc/inspectrum { };
 
   ion3 = callPackage ../applications/window-managers/ion-3 {
-    lua = lua5;
+    lua = lua5_1;
   };
 
   ipe = qt5.callPackage ../applications/graphics/ipe {
