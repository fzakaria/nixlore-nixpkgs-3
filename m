From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qscintilla: fixup qmake files
Date: Thu, 03 Oct 2019 16:39:58 +0000
Message-ID: <70340.patch.58ba18d40e7f@nixpkgs.nixlore.dev>
In-Reply-To: <70340@nixpkgs.nixlore.dev>
References: <70340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70340/commits/58ba18d40e7fab531e144cc63571dba7498b5975
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fallout from https://github.com/NixOS/nixpkgs/pull/56034
---
 pkgs/development/libraries/qscintilla/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
index c75f324bf26e..526b076f8e91 100644
--- a/pkgs/development/libraries/qscintilla/default.nix
+++ b/pkgs/development/libraries/qscintilla/default.nix
@@ -49,6 +49,10 @@ in stdenv.mkDerivation rec {
       --replace '$$[QT_HOST_DATA]/mkspecs'    $out/mkspecs \
       --replace '$$[QT_INSTALL_DATA]/mkspecs' $out/mkspecs \
       --replace '$$[QT_INSTALL_DATA]'         $out/share${lib.optionalString (! withQt5) "/qt"}
+    substituteInPlace features/qscintilla2.prf \
+      --replace '_qt$''${QT_MAJOR_VERSION}'   "" \
+      --replace '$$[QT_INSTALL_LIBS]'         $out/lib \
+      --replace '$$[QT_INSTALL_HEADERS]'      $out/include
   '';
 
   meta = with stdenv.lib; {
