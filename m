From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Try to catch nonexisting attributes
Date: Tue, 02 Apr 2019 11:33:11 +0000
Message-ID: <58777.patch.4484b613871f@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777/commits/4484b613871f2c385022045a1cf6ff88624a3299
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-debian/default.nix | 23 ++++++++++++---------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/build-debian/default.nix b/pkgs/build-support/build-debian/default.nix
index 04c4d71726b2..55a208b052a7 100644
--- a/pkgs/build-support/build-debian/default.nix
+++ b/pkgs/build-support/build-debian/default.nix
@@ -5,23 +5,26 @@
 
 let
   makeArgs = pkg: {
-    src         = if pkg ? src then pkg.src else pkg;
-    name        = pkg.name;
-    diskImage   = vm;
-    extraDebs   = let
-      bInputs = pkgs.lib.flatten pkg.buildInputs; # force to be list
-      debList = builtins.map makeDebList bInputs;
-    in
-      pkgs.lib.flatten debList;
+    meta.schedulingPriority = 50;
+    memSize        = 2047;
+    debRequires    = [];
+    debMaintainer  = "No Body <no@bo.dy>";
+    doInstallCheck = true;
+
+    src            = if pkg ? src then pkg.src else pkg;
+    name           = if pkg ? name then pkg.name else "noname-package";
+    diskImage      = vm;
+    extraDebs      =
+      pkgs.lib.flatten (builtins.map makeDebList (pkgs.lib.flatten pkg.buildInputs));
   };
 
   makeDebList = pkg:
   let
     root = makeArgs pkg;
-    attrList = builtins.filter builtins.isAttrs pkg.buildInputs;
+    attrList = if pkg ? buildInputs then builtins.filter builtins.isAttrs pkg.buildInputs else [];
     mapf     =  p: makeDebList p;
 
-    list = if pkg.buildInputs == null
+    list = if pkg ? buildInputs && pkg.buildInputs == null
       then [] 
       else builtins.map makeDebList attrList;
   in
