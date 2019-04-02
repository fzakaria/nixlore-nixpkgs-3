From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Try to bring dependencies (deb files) into scope of build job
Date: Tue, 02 Apr 2019 11:33:13 +0000
Message-ID: <58777.patch.a379b8bd3ebb@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777/commits/a379b8bd3ebb1b83faa6502342d85738bcbff902
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/build-support/build-debian/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/build-debian/default.nix b/pkgs/build-support/build-debian/default.nix
index 55a208b052a7..aef49b8ce308 100644
--- a/pkgs/build-support/build-debian/default.nix
+++ b/pkgs/build-support/build-debian/default.nix
@@ -15,12 +15,20 @@ let
     name           = if pkg ? name then pkg.name else "noname-package";
     diskImage      = vm;
     extraDebs      =
-      pkgs.lib.flatten (builtins.map makeDebList (pkgs.lib.flatten pkg.buildInputs));
+      let
+        asDebPackage = extrapkg:
+        let
+          name = if extrapkg ? name then extrapkg.name else "noname-package";
+          filename = "${name}-0.0.0-1.amd64.deb";
+        in
+          "${(debPackageFor extrapkg "${name}").outPath}/debs/${filename}";
+      in
+      pkgs.lib.flatten (builtins.map asDebPackage (pkgs.lib.flatten pkg.buildInputs));
   };
 
   makeDebList = pkg:
   let
-    root = makeArgs pkg;
+    root     = makeArgs pkg;
     attrList = if pkg ? buildInputs then builtins.filter builtins.isAttrs pkg.buildInputs else [];
     mapf     =  p: makeDebList p;
 
@@ -37,8 +45,8 @@ let
     list = makeDebList pkg;
   in
     assert (builtins.all builtins.isAttrs list);
-    builtins.map builder list;
-
+    builtins.map builder (pkgs.lib.reverseList list);
+  
   debPackageFor = pkg: name: pkgs.buildEnv {
     inherit name;
     paths = makeDeb pkg;
