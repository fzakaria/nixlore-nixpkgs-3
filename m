From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/44] Replace the merge operators by the fix' and extends functions.
Date: Thu, 17 Mar 2016 21:36:11 +0000
Message-ID: <14000.patch.5ae7356d4292@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/5ae7356d4292ba48ca0e3945a829adda93f64b8b
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index d335ffb8a377..2d0915719736 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -134,19 +134,15 @@ let
 
       customOverrides = self: super:
         lib.optionalAttrs (bootStdenv == null) (overrider self super);
-
-      pkgs_1 = {};
-      pkgs_2 = pkgs_1 // stdenvAdapters pkgs pkgs_1;
-      pkgs_3 = pkgs_2 // trivialBuilders pkgs pkgs_2;
-      pkgs_4 = pkgs_3 // stdenvDefault pkgs pkgs_3;
-      pkgs_5 = pkgs_4 // allPackages pkgs pkgs_4;
-      pkgs_6 = pkgs_5 // aliases pkgs pkgs_5;
-
-      pkgs_7 = pkgs_6 // stdenvOverrides pkgs pkgs_6;
-
-      # The overriden, final packages.
-      pkgs =   pkgs_7 // customOverrides pkgs pkgs_7;
-    in pkgs;
-
+    in
+      lib.fix' (
+        lib.extends customOverrides (
+          lib.extends stdenvOverrides (
+            lib.extends aliases (
+              lib.extends allPackages (
+                lib.extends stdenvDefault (
+                  lib.extends trivialBuilders (
+                    lib.extends stdenvAdapters (
+                      self: {}))))))));
 in
   pkgs
