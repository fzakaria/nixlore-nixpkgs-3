From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/43] glestae: reimplement using mkDerivation
Date: Tue, 24 Nov 2015 14:07:19 +0000
Message-ID: <11248.patch.33d825aaea82@nixpkgs.nixlore.dev>
In-Reply-To: <11248@nixpkgs.nixlore.dev>
References: <11248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11248/commits/33d825aaea825f7fb818a7ac097e3a9c5168ba61
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/glestae/default.nix | 63 ++++++++++++----------------------
 1 file changed, 21 insertions(+), 42 deletions(-)

diff --git a/pkgs/games/glestae/default.nix b/pkgs/games/glestae/default.nix
index 2fa9cd35f76a..2a2809cc805a 100644
--- a/pkgs/games/glestae/default.nix
+++ b/pkgs/games/glestae/default.nix
@@ -1,55 +1,34 @@
-x@{builderDefsPackage
-  , mesa, cmake, lua5, SDL, openal, libvorbis, libogg, zlib, physfs
-  , freetype, libpng, libjpeg, glew, wxGTK28, libxml2, libpthreadstubs
-  , ...}:
-builderDefsPackage
-(a :  
-let 
-  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
-    [];
+{ stdenv, fetchurl
+, mesa, cmake, lua5, SDL, openal, libvorbis, libogg, zlib, physfs
+, freetype, libpng, libjpeg, glew, wxGTK28, libxml2, libpthreadstubs
+}:
 
-  buildInputs = map (n: builtins.getAttr n x)
-    (builtins.attrNames (builtins.removeAttrs x helperArgNames));
-  sourceInfo = rec {
-    baseName="glestae";
-    project="${baseName}";
-    version="0.3.2";
-    name="${baseName}-${version}";
-    nameSuffix="-src";
-    extension="tar.bz2";
-    url="mirror://sourceforge/project/${project}/${version}/${baseName}${nameSuffix}-${version}.${extension}";
-    hash="1k02vf88mms0zbprvy1b1qdwjzmdag5rd1p43f0gpk1sms6isn94";
-  };
-in
-rec {
-  src = a.fetchurl {
-    url = sourceInfo.url;
-    sha256 = sourceInfo.hash;
-  };
+stdenv.mkDerivation rec {
+  name = "glestae-${version}";
+  version = "0.3.2";
 
-  inherit (sourceInfo) name version;
-  inherit buildInputs;
+  src = fetchurl {
+    url = "mirror://sourceforge/project/glestae/${version}/glestae-src-${version}.tar.bz2";
+    sha256 = "1k02vf88mms0zbprvy1b1qdwjzmdag5rd1p43f0gpk1sms6isn94";
+  };
 
-  /* doConfigure should be removed if not needed */
-  phaseNames = ["doCmake" "doMakeInstall"];
+  buildInputs =
+    [ mesa cmake lua5 SDL openal libvorbis libogg zlib physfs
+      freetype libpng libjpeg glew wxGTK28 libxml2 libpthreadstubs
+    ];
 
   cmakeFlags = [
     "-DLUA_LIBRARIES=-llua"
     "-DGAE_DATA_DIR=$out/share/glestae"
   ];
-      
+
   meta = {
     description = "A 3D RTS - fork of inactive Glest project";
-    maintainers = [ a.lib.maintainers.raskin ];
-    platforms = a.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.raskin ];
+    platforms = stdenv.lib.platforms.linux;
     # Note that some data seems to be under separate redistributable licenses
-    license = a.lib.licenses.gpl2Plus;
+    license = stdenv.lib.licenses.gpl2Plus;
     broken = true;
+    downloadPage = "http://sourceforge.net/projects/glestae/files/0.3.2/";
   };
-  passthru = {
-    updateInfo = {
-      downloadPage = "http://sourceforge.net/projects/glestae/files/0.3.2/";
-    };
-  };
-}) x
-
+}
