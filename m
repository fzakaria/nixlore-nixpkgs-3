From: "Edward O'Callaghan" <eocallaghan@alterapraxis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applications/misc/yate: Bump from version 2 to 5.4.x
Date: Mon, 26 Jan 2015 17:14:57 +0000
Message-ID: <5990.patch.fe0c5772c9c4@nixpkgs.nixlore.dev>
In-Reply-To: <5990@nixpkgs.nixlore.dev>
References: <5990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5990/commits/fe0c5772c9c4d6ce04f830fc5ae3f5ab2365a23a
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Edward O'Callaghan <eocallaghan@alterapraxis.com>
---
 pkgs/applications/misc/yate/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/yate/default.nix b/pkgs/applications/misc/yate/default.nix
index e65faeac6c2a..ed4d6f9af0ac 100644
--- a/pkgs/applications/misc/yate/default.nix
+++ b/pkgs/applications/misc/yate/default.nix
@@ -3,10 +3,10 @@
 let inherit (composableDerivation) edf wwf; in
 
 composableDerivation.composableDerivation {} ( fixed : {
-  name = "yate-2.2.0_1";
+  name = "yate-5.4.0-1";
 
   src = fetchurl {
-    url = http://yate.null.ro/tarballs/yate2/yate2.tar.gz;
+    url = http://voip.null.ro/tarballs/yate5/${name}.tar.gz;
     sha256 = "1z1rvzcw6449cvczig1dkh6rlp6f8zv649sk0ldz38mwkyd07257";
   };
 
@@ -28,11 +28,13 @@ composableDerivation.composableDerivation {} ( fixed : {
         -e 's@-Wl,--retain-symbols-file@@'
     '';
 
-  meta = { 
+  meta = {
     description = "YATE - Yet Another Telephony Engine";
     homepage = http://yate.null.ro/;
-    license = ["GPL" "MPL"]; # Yate's license is GPL with an exception for linking with OpenH323 and PWlib (licensed under MPL).
-    maintainers = [ lib.maintainers.marcweber ];
+    # Yate's license is GPL with an exception for linking with
+    # OpenH323 and PWlib (licensed under MPL).
+    license = ["GPL" "MPL"];
+    maintainers = [ lib.maintainers.funfunctor ];
     platforms = lib.platforms.linux;
   };
 
