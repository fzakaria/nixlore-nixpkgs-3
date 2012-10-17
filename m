From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] - fetchurl the default version (thanks bbenoist). Make the full version the default, remove the test for platform, and specify the platform in the metadata. Clean up the src assignment to be more clear. Update license to be unfree.
Date: Wed, 17 Oct 2012 03:22:52 +0000
Message-ID: <159.patch.fefb2f8ceb8a@nixpkgs.nixlore.dev>
In-Reply-To: <159@nixpkgs.nixlore.dev>
References: <159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159/commits/fefb2f8ceb8a4795d38d7b332a2dce4a0021a782
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/worldofgoo/default.nix | 57 ++++++++++++++-----------------
 1 file changed, 25 insertions(+), 32 deletions(-)

diff --git a/pkgs/games/worldofgoo/default.nix b/pkgs/games/worldofgoo/default.nix
index 0226edc34236..60dac6c94a01 100644
--- a/pkgs/games/worldofgoo/default.nix
+++ b/pkgs/games/worldofgoo/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, config, requireFile
+{ stdenv, config, requireFile, fetchurl
 , libX11, libXext, libXau, libxcb, libXdmcp , SDL, SDL_mixer, libvorbis, mesa
-, demo ? true }:
+, demo ? false }:
 
 # TODO: add i686 support
 
@@ -9,35 +9,28 @@ stdenv.mkDerivation rec {
     then "WorldOfGooDemo-1.41"
     else "WorldofGoo-1.41";
 
-  src = if stdenv.system == "x86_64-linux"
-    then if demo 
-      then 
-        requireFile {
-           message = ''
-             We cannot download the demo version automatically, please go to 
-             http://worldofgoo.com/dl2.php?lk=demo, then add it to your nix store.
-             You can do this by using "nix-prefetch-url file://WorldOfGooDemo.1.41.tar.gz" in the
-             directory where you saved it.
-             '';
-           name = "WorldOfGooDemo.1.41.tar.gz";
-           sha256 = "0ndcix1ckvcj47sgndncr3hxjcg402cbd8r16rhq4cc43ibbaxri";
-         }
-      else
-        requireFile {
-           message = ''
-             We cannot download the commercial version automatically, as you require a license.
-             Once you bought a license, you need to add your downloaded version to the nix store.
-             You can do this by using "nix-prefetch-url file://WorldOfGooSetup.1.41.tar.gz" in the
-             directory where you saved it.
-             '';
-           name = "WorldOfGooSetup.1.41.tar.gz";
-           sha256 = "0rj5asx4a2x41ncwdby26762my1lk1gaqar2rl8dijfnpq8qlnk7";
-         }
+  goBuyItNow = '' 
+    We cannot download the full version automatically, as you require a license.
+    Once you bought a license, you need to add your downloaded version to the nix store.
+    You can do this by using "nix-prefetch-url file://WorldOfGooSetup.1.41.tar.gz" in the
+    directory where you saved it.
+
+    Or you can install the demo version: 'nix-env -i -A pkgs.worldofgoo_demo'. 
+  ''; 
+
+  src = if demo 
+    then 
+      fetchurl {
+        url = "http://worldofgoo.com/dl2.php?lk=demo&filename=WorldOfGooDemo.1.41.tar.gz";
+        name = "WorldOfGooDemo.1.41.tar.gz";
+        sha256 = "0ndcix1ckvcj47sgndncr3hxjcg402cbd8r16rhq4cc43ibbaxri";
+       }
     else
-      throw ''
-        This World of Goo nix package only supports linux and x86-64 cpus. i686
-        binaries exist, but this expression needs to be updated to support them.
-      '';
+      requireFile {
+        message = goBuyItNow;
+        name = "WorldOfGooSetup.1.41.tar.gz";
+        sha256 = "0rj5asx4a2x41ncwdby26762my1lk1gaqar2rl8dijfnpq8qlnk7";
+      };
 
   phases = "unpackPhase installPhase";
 
@@ -72,9 +65,9 @@ stdenv.mkDerivation rec {
       game, or that they are extremely delicious.
     '';
     homepage = http://worldofgoo.com;
-    license = [ "proprietary" ];
+    license = [ "unfree" ];
     maintainers = with stdenv.lib.maintainers; [ jcumming ];
-    #platforms = with stdenv.lib.platforms; linux; // no hydra builds
+    platforms = [ "x86_64-linux"] ;
   };
 
 }
