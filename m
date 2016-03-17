From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/44] Inline pkgsFun in pkgsWithOverrides.
Date: Thu, 17 Mar 2016 21:35:58 +0000
Message-ID: <14000.patch.335a969d458e@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/335a969d458e72a4f9049f247ea33dde8cb10630
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 39626a7485f7..135ec2a49d29 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -112,18 +112,6 @@ let
   # returned by the `overrider' function (see above).  Warning: this
   # function is very expensive!
   pkgsWithOverrides = overrider:
-    let
-      # The un-overriden packages, passed to `overrider'.
-      pkgs_6 = pkgsFun pkgs;
-
-      pkgs_7 = pkgs_6 // overrider pkgs pkgs_6;
-
-      # The overriden, final packages.
-      pkgs =   pkgs_7 // stdenvOverrides pkgs_6;
-    in pkgs;
-
-  # The package compositions.  Yes, this isn't properly indented.
-  pkgsFun = pkgs:
     let
       # Helper functions that are exported through `pkgs'.
       helperFunctions =
@@ -140,8 +128,13 @@ let
 
       aliases = import ./aliases.nix self;
 
-     in
-       helperFunctions // stdenvDefault // self // aliases;
+      pkgs_6 = helperFunctions // stdenvDefault // self // aliases;
+
+      pkgs_7 = pkgs_6 // overrider pkgs pkgs_6;
+
+      # The overriden, final packages.
+      pkgs =   pkgs_7 // stdenvOverrides pkgs_6;
+    in pkgs;
 
 in
   pkgs
