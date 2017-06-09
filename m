From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arphic: style fixes
Date: Fri, 09 Jun 2017 07:20:47 +0000
Message-ID: <26482.patch.6e604ec68c2f@nixpkgs.nixlore.dev>
In-Reply-To: <26482@nixpkgs.nixlore.dev>
References: <26482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26482/commits/6e604ec68c2f849dad045194bf3701202c0ed4ec
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/arphic/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/data/fonts/arphic/default.nix b/pkgs/data/fonts/arphic/default.nix
index 40f5480c0861..b392ac79b2da 100644
--- a/pkgs/data/fonts/arphic/default.nix
+++ b/pkgs/data/fonts/arphic/default.nix
@@ -15,14 +15,12 @@
 
     phases = [ "unpackPhase" "installPhase" ];
 
-    installPhase =
-      ''
-      mkdir -p $out/share/fonts $out/share/fonts/truetype
-      cp -v ukai.ttc $out/share/fonts/truetype/arphic-ukai.ttc
+    installPhase = ''
+      install -D -v ukai.ttc $out/share/fonts/truetype/arphic-ukai.ttc
       cd $out/share/fonts
       mkfontdir
       mkfontscale
-      '';
+    '';
 
     meta = with stdenv.lib; {
       description = "CJK Unicode font Kai style";
@@ -48,14 +46,12 @@
 
     phases = [ "unpackPhase" "installPhase" ];
 
-    installPhase =
-      ''
-      mkdir -p $out/share/fonts $out/share/fonts/truetype
-      cp -v uming.ttc $out/share/fonts/truetype/arphic-uming.ttc
+    installPhase = ''
+      install -D -v uming.ttc $out/share/fonts/truetype/arphic-uming.ttc
       cd $out/share/fonts
       mkfontdir
       mkfontscale
-      '';
+    '';
 
     meta = with stdenv.lib; {
       description = "CJK Unicode font Ming style";
