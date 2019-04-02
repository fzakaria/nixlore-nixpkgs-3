From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] [WIP] Add recursive debian builder function(s)
Date: Tue, 02 Apr 2019 11:33:09 +0000
Message-ID: <58777.patch.6ca571c2538a@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777/commits/6ca571c2538a05090306facf5e7e92cee73c00ab
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a WIP patch and should not hit nixpkgs as-is.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/build-support/build-debian/default.nix | 46 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/build-support/build-debian/default.nix

diff --git a/pkgs/build-support/build-debian/default.nix b/pkgs/build-support/build-debian/default.nix
new file mode 100644
index 000000000000..04c4d71726b2
--- /dev/null
+++ b/pkgs/build-support/build-debian/default.nix
@@ -0,0 +1,46 @@
+{ pkgs
+, builder ? pkgs.releaseTools.debBuild
+, vm      ? (pkgs.vmTools.diskImageFuns.debian8x86_64 {})
+}:
+
+let
+  makeArgs = pkg: {
+    src         = if pkg ? src then pkg.src else pkg;
+    name        = pkg.name;
+    diskImage   = vm;
+    extraDebs   = let
+      bInputs = pkgs.lib.flatten pkg.buildInputs; # force to be list
+      debList = builtins.map makeDebList bInputs;
+    in
+      pkgs.lib.flatten debList;
+  };
+
+  makeDebList = pkg:
+  let
+    root = makeArgs pkg;
+    attrList = builtins.filter builtins.isAttrs pkg.buildInputs;
+    mapf     =  p: makeDebList p;
+
+    list = if pkg.buildInputs == null
+      then [] 
+      else builtins.map makeDebList attrList;
+  in
+    if pkg == null
+    then []
+    else [root] ++ pkgs.lib.flatten list;
+
+  makeDeb = pkg:
+  let
+    list = makeDebList pkg;
+  in
+    assert (builtins.all builtins.isAttrs list);
+    builtins.map builder list;
+
+  debPackageFor = pkg: name: pkgs.buildEnv {
+    inherit name;
+    paths = makeDeb pkg;
+  };
+in
+{
+  inherit makeArgs makeDebList makeDeb debPackageFor;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 044a369b065d..440d4a5f9d42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -145,6 +145,8 @@ in
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
+  buildRecDebpkg = callPackage ../build-support/build-debian {};
+
   castxml = callPackage ../development/tools/castxml { };
 
   cmark = callPackage ../development/libraries/cmark { };
