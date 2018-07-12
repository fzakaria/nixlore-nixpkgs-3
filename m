From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radare2-cutter: don't wrap, shouldn't be needed (and might be wrong)
Date: Thu, 12 Jul 2018 18:07:23 +0000
Message-ID: <43425.patch.b30a690af76f@nixpkgs.nixlore.dev>
In-Reply-To: <43425@nixpkgs.nixlore.dev>
References: <43425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43425/commits/b30a690af76f0445a2b9cc74738d179f5b755bac
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was working around mixed qt versions apparently,
which I've fixed and it is no longer needed.

Sorry about that.
---
 .../tools/analysis/radare2-cutter/default.nix         | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/analysis/radare2-cutter/default.nix b/pkgs/development/tools/analysis/radare2-cutter/default.nix
index 4aec0f65783a..e35b00050419 100644
--- a/pkgs/development/tools/analysis/radare2-cutter/default.nix
+++ b/pkgs/development/tools/analysis/radare2-cutter/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub
 # nativeBuildInputs
-, qmake, pkgconfig, makeWrapper
+, qmake, pkgconfig
 # Qt
 , qtbase, qtsvg, qtwebengine
 # buildInputs
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
       --replace "include(lib_radare2.pri)" ""
   '';
 
-  nativeBuildInputs = [ qmake pkgconfig makeWrapper ];
+  nativeBuildInputs = [ qmake pkgconfig ];
   buildInputs = [ qtbase qtsvg qtwebengine radare2 python3 ];
 
   qmakeFlags = [
@@ -42,13 +42,6 @@ stdenv.mkDerivation rec {
     "CUTTER_ENABLE_JUPYTER=false"
   ];
 
-  # Fix crash on startup in some situations
-  postInstall = ''
-    wrapProgram $out/bin/Cutter \
-      --prefix QT_PLUGIN_PATH : ${qtbase.bin}/${qtbase.qtPluginPrefix} \
-      --prefix LD_LIBRARY_PATH : ${qtbase.out}/lib
-  '';
-
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
