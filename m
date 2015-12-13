From: "Mathieu Boespflug" <m@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] haskell: Rename file where buildStackProject is defined.
Date: Sun, 13 Dec 2015 19:25:58 +0000
Message-ID: <11687.patch.ff9cba94f684@nixpkgs.nixlore.dev>
In-Reply-To: <11687@nixpkgs.nixlore.dev>
References: <11687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11687/commits/ff9cba94f68428ebe31a057892ae32de85d76bfb
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/haskell/stack.nix          | 40 -------------------
 .../haskell-modules/generic-stack-builder.nix | 40 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           |  2 +-
 3 files changed, 41 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/build-support/haskell/stack.nix
 create mode 100644 pkgs/development/haskell-modules/generic-stack-builder.nix

diff --git a/pkgs/build-support/haskell/stack.nix b/pkgs/build-support/haskell/stack.nix
deleted file mode 100644
index 80b702039557..000000000000
--- a/pkgs/build-support/haskell/stack.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ stdenv, ghc, pkgconfig, glibcLocales }:
-
-with stdenv.lib;
-
-{ buildInputs ? []
-, extraArgs ? []
-, LD_LIBRARY_PATH ? ""
-, ...
-}@args:
-
-stdenv.mkDerivation (args // {
-
-  buildInputs =
-    buildInputs ++
-    optional stdenv.isLinux glibcLocales ++
-    [ ghc pkgconfig ];
-  
-  STACK_IN_NIX_SHELL=1;
-  STACK_IN_NIX_EXTRA_ARGS =
-    concatMap (pkg: ["--extra-lib-dirs=${pkg}/lib"
-                     "--extra-include-dirs=${pkg}/include"]) buildInputs ++
-    extraArgs;
-
-  # XXX: workaround for https://ghc.haskell.org/trac/ghc/ticket/11042.
-  LD_LIBRARY_PATH = "${makeLibraryPath buildInputs}:${LD_LIBRARY_PATH}";
-
-  preferLocalBuild = true;
-
-  configurePhase = args.configurePhase or "stack setup";
-
-  buildPhase = args.buildPhase or "stack build";
-
-  checkPhase = args.checkPhase or "stack test";
-
-  doCheck = args.doCheck or true;
-
-  installPhase = args.installPhase or ''
-    stack --local-bin-path=$out/bin build --copy-bins
-  '';
-})
diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
new file mode 100644
index 000000000000..80b702039557
--- /dev/null
+++ b/pkgs/development/haskell-modules/generic-stack-builder.nix
@@ -0,0 +1,40 @@
+{ stdenv, ghc, pkgconfig, glibcLocales }:
+
+with stdenv.lib;
+
+{ buildInputs ? []
+, extraArgs ? []
+, LD_LIBRARY_PATH ? ""
+, ...
+}@args:
+
+stdenv.mkDerivation (args // {
+
+  buildInputs =
+    buildInputs ++
+    optional stdenv.isLinux glibcLocales ++
+    [ ghc pkgconfig ];
+  
+  STACK_IN_NIX_SHELL=1;
+  STACK_IN_NIX_EXTRA_ARGS =
+    concatMap (pkg: ["--extra-lib-dirs=${pkg}/lib"
+                     "--extra-include-dirs=${pkg}/include"]) buildInputs ++
+    extraArgs;
+
+  # XXX: workaround for https://ghc.haskell.org/trac/ghc/ticket/11042.
+  LD_LIBRARY_PATH = "${makeLibraryPath buildInputs}:${LD_LIBRARY_PATH}";
+
+  preferLocalBuild = true;
+
+  configurePhase = args.configurePhase or "stack setup";
+
+  buildPhase = args.buildPhase or "stack build";
+
+  checkPhase = args.checkPhase or "stack test";
+
+  doCheck = args.doCheck or true;
+
+  installPhase = args.installPhase or ''
+    stack --local-bin-path=$out/bin build --copy-bins
+  '';
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 9b7bdd015051..540343aa02d8 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -4,7 +4,7 @@ rec {
 
   lib = import ../development/haskell-modules/lib.nix { inherit pkgs; };
 
-  buildStackProject = callPackage ../build-support/haskell/stack.nix { };
+  buildStackProject = callPackage ../development/haskell-modules/generic-stack-builder.nix { };
 
   compiler = {
 
