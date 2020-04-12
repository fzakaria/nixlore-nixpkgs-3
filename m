From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] Write a prototype derivation that knows allInputs
Date: Sun, 12 Apr 2020 20:50:55 +0000
Message-ID: <85103.patch.242a7da5b7a1@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/242a7da5b7a116b374cd01523a32fa7d72c43b1e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix  | 51 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 +++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/build-support/neowrap.nix

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
new file mode 100644
index 000000000000..a6e0e02ce122
--- /dev/null
+++ b/pkgs/build-support/neowrap.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildEnv
+, jq
+}:
+
+pkgList:
+
+let
+  wrapper = {
+    extraMakeWrapperArgs ? ""
+  }:
+  let
+    # recursive function that goes deep through the dependency graph of a given
+    # list of packages and creates a list of all buildInputs they all depend
+    # on. The 2nd argument pkgsFound is used internally and it's expected to be
+    # [] at the first call.
+    getAllInputs = 
+      pkgs:
+      pkgsFound:
+      map (
+        pkg:
+        if (builtins.typeOf pkg) == "set" then
+          if builtins.hasAttr "buildInputs" pkg then
+            # builtins.trace "pkg is of type ${(builtins.typeOf pkg)} and it's ${(builtins.toJSON pkg)}" (getAllInputs pkg.buildInputs pkgsFound ++ [ pkg ])
+            (getAllInputs pkg.buildInputs pkgsFound ++ [ pkg ])
+          else
+            pkgsFound ++ [ pkg ]
+        else
+          # builtins.trace "pkg is not a set but a ${(builtins.typeOf pkg)} at ${(builtins.toJSON pkg)}, current pkgsFound is ${(builtins.toJSON pkgsFound)}" pkgsFound
+          pkgsFound
+      ) pkgs;
+    # allInputs = builtins.trace "allinputs is ${builtins.toJSON (getAllInputs pkgList [])}" (getAllInputs pkgList []);
+    allInputs = lib.lists.flatten (getAllInputs pkgList []);
+    # filter out of all the inputs the packages with the propagateEnv attribute
+    envPkgs = builtins.filter (
+      pkg:
+      (builtins.hasAttr "propagateEnv" pkg)
+    ) allInputs;
+  in
+  buildEnv {
+    name = "runtime-env";
+    paths = pkgList;
+
+    buildInputs = [ jq ];
+    postBuild = ''
+      printf '%s\n' ${builtins.concatStringsSep " " envPkgs}
+      exit 1
+    '';
+  };
+in
+  lib.makeOverridable wrapper
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b22a35f4f5e4..d2d6eb1de35c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -147,6 +147,10 @@ in
 
   buildFHSUserEnv = callPackage ../build-support/build-fhs-userenv { };
 
+  wrapWithRuntimeDeps = callPackage ../build-support/neowrap.nix { }; # not actually a package
+
+  somthing-else = wrapWithRuntimeDeps mutt { };
+
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
   castget = callPackage ../applications/networking/feedreaders/castget { };
