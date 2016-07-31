From: "Mohammed Yaseen Mowzer" <yaseen@mowzer.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] geogebra: Make meta.license more detailed
Date: Sun, 31 Jul 2016 12:40:47 +0000
Message-ID: <17400.patch.73f825b480ed@nixpkgs.nixlore.dev>
In-Reply-To: <17400@nixpkgs.nixlore.dev>
References: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400/commits/73f825b480ed9ccf970fde45cd76c9bd94b79397
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                                    |  6 ++++++
 pkgs/applications/science/math/geogebra/default.nix | 10 +++++-----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index f01712500e74..9d75c619db6a 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -195,6 +195,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Unspecified free software license";
   };
 
+  geogebra = {
+    fullName = "GeoGebra Non-Commercial License Agreement";
+    url = "https://www.geogebra.org/license";
+    free = false;
+  };
+
   gpl1 = spdx {
     spdxId = "GPL-1.0";
     fullName = "GNU General Public License v1.0 only";
diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
index c375af75b5cf..0b5f776126d3 100644
--- a/pkgs/applications/science/math/geogebra/default.nix
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -25,17 +25,17 @@ in
       EOF
 
       chmod +x "$out/bin/geogebra"
-      '';
+    '';
 
     meta = {
       description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
       longDescription = ''
-      Dynamic mathematics software for all levels of education that brings
-      together geometry, algebra, spreadsheets, graphing, statistics and
-      calculus in one easy-to-use package.
+        Dynamic mathematics software for all levels of education that brings
+        together geometry, algebra, spreadsheets, graphing, statistics and
+        calculus in one easy-to-use package.
       '';
       homepage = https://www.geogebra.org/;
-      license = "free";
+      license = with stdenv.lib.licenses; [gpl3  cc-by-nc-sa-30 geogebra];
       platforms = stdenv.lib.platforms.all;
     };
   }
