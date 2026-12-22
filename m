From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] androidndkPkgs: pass the bundled Clang version to cc-wrapper
Date: Tue, 22 Dec 2026 01:35:40 +0000
Message-ID: <605803.patch.86ee94ed040f@nixpkgs.nixlore.dev>
In-Reply-To: <605803@nixpkgs.nixlore.dev>
References: <605803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605803/commits/86ee94ed040f5fd8076bdef130c5c50dc07e7f75
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the NDK version caused cc-wrapper to pass an unsupported
-mtls-dialect=gnu2 flag on r28 x86 builds.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix |  4 ++++
 pkgs/development/androidndk-pkgs/default.nix         | 12 ++++++------
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index 3b8964a0dcb6..1ebaa86c05e3 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -7,6 +7,7 @@
   wrapBintoolsWith,
   wrapCCWith,
   autoPatchelfHook,
+  clangVersion,
   llvmPackages,
   buildAndroidndk,
   androidndk,
@@ -168,6 +169,9 @@ else
 
     clang = wrapCCWith {
       cc = binaries // {
+        # cc-wrapper selects flags based on the bundled Clang version.
+        version = clangVersion;
+
         # for packages expecting libcompiler-rt, etc. to come from here (stdenv.cc.cc.lib)
         lib = targetAndroidndkPkgs.libraries;
       };
diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
index b98a2fad188c..ede612e41d54 100644
--- a/pkgs/development/androidndk-pkgs/default.nix
+++ b/pkgs/development/androidndk-pkgs/default.nix
@@ -9,7 +9,7 @@
 
 let
   makeNdkPkgs =
-    ndkVersion: llvmPackages:
+    ndkVersion: clangVersion:
     let
       buildAndroidComposition = buildPackages.buildPackages.androidenv.composeAndroidPackages {
         includeNDK = true;
@@ -23,7 +23,7 @@ let
       majorVersion = lib.versions.major ndkVersion;
     in
     import ./androidndk-pkgs.nix {
-      inherit config lib;
+      inherit config lib clangVersion;
       inherit (buildPackages)
         makeWrapper
         autoPatchelfHook
@@ -36,7 +36,7 @@ let
         ;
 
       # For hardeningUnsupportedFlagsByTargetPlatform
-      inherit llvmPackages;
+      llvmPackages = pkgs."llvmPackages_${lib.versions.major clangVersion}";
 
       # buildPackages.foo rather than buildPackages.buildPackages.foo would work,
       # but for splicing messing up on infinite recursion for the variants we
@@ -53,7 +53,7 @@ let
 in
 
 lib.recurseIntoAttrs {
-  "28" = makeNdkPkgs "28.0.13004108" pkgs.llvmPackages_19;
-  "29" = makeNdkPkgs "29.0.14206865" pkgs.llvmPackages_21;
-  "30" = makeNdkPkgs "30.0.16248370" pkgs.llvmPackages_21;
+  "28" = makeNdkPkgs "28.0.13004108" "19.0.0";
+  "29" = makeNdkPkgs "29.0.14206865" "21.0.0";
+  "30" = makeNdkPkgs "30.0.16248370" "21.0.0";
 }
