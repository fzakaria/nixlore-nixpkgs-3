From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] retroarch: fix style
Date: Sun, 15 Dec 2013 15:49:41 +0000
Message-ID: <1384.patch.933bc51ac488@nixpkgs.nixlore.dev>
In-Reply-To: <1384@nixpkgs.nixlore.dev>
References: <1384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1384/commits/933bc51ac4889b14174fc9f1a21c553fa47644e6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
index b619dc8aba28..8bc53da8f0c8 100644
--- a/pkgs/misc/emulators/retroarch/default.nix
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -6,14 +6,6 @@
 stdenv.mkDerivation rec {
   name = "retroarch-0.9.9.7";
 
-  meta = {
-    description = "Modular multi-system game/emulator system";
-    homepage = "http://www.libretro.com/";
-    license = stdenv.lib.licenses.gpl3Plus;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ iyzsong ];
-  };
-
   src = fetchgit {
     url = "https://github.com/libretro/RetroArch.git";
     rev = "ea0c4880556e0f9d1fe8253ddc713bc743b00e1b";
@@ -25,5 +17,15 @@ stdenv.mkDerivation rec {
     libXxf86vm libXinerama libXv
   ];
 
-  configureFlags = "--global-config-dir=$(out)/etc";
+  preConfigure = ''
+    configureFlags="--global-config-dir=$out/etc"
+  '';
+ 
+  meta = {
+    description = "Modular multi-system game/emulator system";
+    homepage = "http://www.libretro.com/";
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ iyzsong ];
+  };
 }
