From: "Martin Puppe" <dev@mpuppe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qtkeychain: correctly define buildInputs
Date: Wed, 23 Oct 2019 23:26:25 +0000
Message-ID: <71874.patch.143844e5128d@nixpkgs.nixlore.dev>
In-Reply-To: <71874@nixpkgs.nixlore.dev>
References: <71874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71874/commits/143844e5128d034b43396af244bf7e986fb03f70
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of a small mistake in the use of lib.lists.optional [^1],
libsecret was not being used during the build of qtkeychain. This commit
fixes that mistake. But since including libsecret apparently breaks some
packages, this commit makes the inclusion of libsecret optional via the
withLibsecret option, which defaults to false. Therefore, this change
should be free of any consequences.

Note that this commit also changes one occurrence of lib.lists.optional
that is used for Darwin-specific buildInputs. I have tested (with
nix-review) whether this breaks anything on macOS. Everything seems to
be fine. The output of nix-review has been: “Nothing changed."

[^1]: lib.lists.optional wraps its input in a list. Therefore, the argument to
this function should usually not be a list because then the result is a
nested list, which is, in most cases, not the desired output.
lib.lists.optionals — note the ’s’ at the end — on the other hand does
not wrap its input in a list.
---
 pkgs/development/libraries/qtkeychain/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
index 3de84d859111..0a1807d1422c 100644
--- a/pkgs/development/libraries/qtkeychain/default.nix
+++ b/pkgs/development/libraries/qtkeychain/default.nix
@@ -1,9 +1,11 @@
 { stdenv, fetchFromGitHub, cmake, pkgconfig, qt4 ? null
 , withQt5 ? false, qtbase ? null, qttools ? null
 , darwin ? null
-, libsecret
+, withLibsecret ? false, libsecret
 }:
 
+let useLibsecret = !stdenv.isDarwin && withLibsecret; in
+
 assert withQt5 -> qtbase != null;
 assert withQt5 -> qttools != null;
 assert stdenv.isDarwin -> darwin != null;
@@ -21,15 +23,18 @@ stdenv.mkDerivation rec {
 
   patches = if withQt5 then null else [ ./0001-Fixes-build-with-Qt4.patch ];
 
-  cmakeFlags = [ "-DQT_TRANSLATIONS_DIR=share/qt/translations" ];
+  cmakeFlags = [
+    "-DQT_TRANSLATIONS_DIR=share/qt/translations"
+    ("-DLIBSECRET_SUPPORT=" + (if useLibsecret then "ON" else "OFF"))
+  ];
 
   nativeBuildInputs = [ cmake ]
-    ++ stdenv.lib.optional (!stdenv.isDarwin) [ pkgconfig ] # for finding libsecret
+    ++ stdenv.lib.optionals useLibsecret [ pkgconfig ] # for finding libsecret
   ;
 
-  buildInputs = stdenv.lib.optional (!stdenv.isDarwin) [ libsecret ]
+  buildInputs = stdenv.lib.optionals useLibsecret [ libsecret ]
     ++ (if withQt5 then [ qtbase qttools ] else [ qt4 ])
-    ++ stdenv.lib.optional stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    ++ stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
       CoreFoundation Security
     ])
   ;
