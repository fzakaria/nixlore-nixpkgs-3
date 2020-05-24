From: "Gregor Pogacnik" <1640719+fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] SleepyHead: explicit qt deps (veprbl's suggestion)
Date: Sun, 24 May 2020 19:09:01 +0000
Message-ID: <88806.patch.91b550b5821d@nixpkgs.nixlore.dev>
In-Reply-To: <88806@nixpkgs.nixlore.dev>
References: <88806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88806/commits/91b550b5821d551a23153229e9e2d90591be6bc8
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sleepyhead/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/sleepyhead/default.nix b/pkgs/applications/misc/sleepyhead/default.nix
index a1c0e35040d4..17c5ec9be265 100644
--- a/pkgs/applications/misc/sleepyhead/default.nix
+++ b/pkgs/applications/misc/sleepyhead/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, fetchgit, qt5, zlib, libGLU, libX11, wrapQtAppsHook }:
+{ lib, stdenv, mkDerivation, fetchgit, zlib, libGLU, libX11, qtbase, qtwebkit, qtserialport, wrapQtAppsHook }:
 
 let
   name = "sleepyhead-${version}";
   version = "1.0.0-beta-git";
-in qt5.mkDerivation {
+in mkDerivation {
   inherit name;
 
   src = fetchgit {
@@ -13,7 +13,7 @@ in qt5.mkDerivation {
   };
 
   buildInputs = [
-    qt5.qtbase qt5.qtwebkit qt5.qtserialport
+    qtbase qtwebkit qtserialport
     zlib
     libGLU
     libX11
