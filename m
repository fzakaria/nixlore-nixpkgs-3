From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/tree: remove empty files
Date: Tue, 22 Sep 2026 14:36:03 +0000
Message-ID: <565872.patch.9a15166fa4df@nixpkgs.nixlore.dev>
In-Reply-To: <565872@nixpkgs.nixlore.dev>
References: <565872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565872/commits/9a15166fa4dff5f3ed74f3698b66ade3a4c6763c
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers.md                          |  2 +-
 doc/build-helpers/images.md                   |  3 --
 .../images/appimagetools.section.md           |  1 +
 doc/build-helpers/special.md                  |  3 --
 doc/build-helpers/special/buildenv.section.md |  1 +
 doc/channels.chapter.md                       |  1 +
 doc/functions/library.md                      |  1 +
 doc/getting-started/first-package.chapter.md  |  1 +
 doc/getting-started/getting-started.part.md   |  1 -
 doc/hooks/index.md                            |  2 +-
 doc/interoperability.md                       |  1 -
 doc/interoperability/cyclonedx.md             |  1 +
 doc/interoperability/openxr.md                |  2 +-
 doc/lib.md                                    |  1 -
 doc/nav.json                                  | 44 ++-----------------
 doc/stdenv.md                                 |  1 -
 doc/stdenv/stdenv.chapter.md                  |  3 +-
 doc/toolchains.md                             |  1 -
 doc/toolchains/llvm.chapter.md                |  1 +
 doc/using-nixpkgs.md                          |  1 -
 lib/customisation.nix                         |  2 +-
 21 files changed, 16 insertions(+), 58 deletions(-)
 delete mode 100644 doc/build-helpers/images.md
 delete mode 100644 doc/build-helpers/special.md
 delete mode 100644 doc/getting-started/getting-started.part.md
 delete mode 100644 doc/interoperability.md
 delete mode 100644 doc/lib.md
 delete mode 100644 doc/stdenv.md
 delete mode 100644 doc/toolchains.md
 delete mode 100644 doc/using-nixpkgs.md

diff --git a/doc/build-helpers.md b/doc/build-helpers.md
index 8c201cbfb306..350d212a5621 100644
--- a/doc/build-helpers.md
+++ b/doc/build-helpers.md
@@ -9,7 +9,7 @@ This is not to be confused with the [`builder` argument of the Nix `derivation`
 Such a function is usually designed to abstract over a typical workflow for a given programming language or framework.
 This allows declaring a build recipe by setting a limited number of options relevant to the particular use case instead of using the `derivation` function directly.
 
-[`stdenv.mkDerivation`](#part-stdenv) is the most widely used build helper and serves as a basis for many others.
+[`stdenv.mkDerivation`](#sec-using-stdenv) is the most widely used build helper and serves as a basis for many others.
 In addition, it offers various options to customize parts of the builds.
 
 There is no uniform interface for build helpers.
diff --git a/doc/build-helpers/images.md b/doc/build-helpers/images.md
deleted file mode 100644
index 5e4248391a36..000000000000
--- a/doc/build-helpers/images.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# Images {#chap-images}
-
-This chapter describes tools for creating various types of images.
diff --git a/doc/build-helpers/images/appimagetools.section.md b/doc/build-helpers/images/appimagetools.section.md
index c4ba31fcdc3d..31e687b8efad 100644
--- a/doc/build-helpers/images/appimagetools.section.md
+++ b/doc/build-helpers/images/appimagetools.section.md
@@ -1,4 +1,5 @@
 # pkgs.appimageTools {#sec-pkgs-appimageTools}
+[]{#chap-images} <!-- legacy anchor -->
 
 `pkgs.appimageTools` is a set of functions for extracting and wrapping [AppImage](https://appimage.org/) files.
 They are meant to be used if traditional packaging from source is infeasible, or if it would take too long.
diff --git a/doc/build-helpers/special.md b/doc/build-helpers/special.md
deleted file mode 100644
index 0752ee249f48..000000000000
--- a/doc/build-helpers/special.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# Special build helpers {#chap-special}
-
-This chapter describes several special build helpers.
diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
index e21898c2a27f..72b6ef048edd 100644
--- a/doc/build-helpers/special/buildenv.section.md
+++ b/doc/build-helpers/special/buildenv.section.md
@@ -1,4 +1,5 @@
 # buildEnv {#sec-buildEnv}
+[]{#chap-special} <!-- legacy anchor -->
 
 `buildEnv` constructs a derivation containing directories and symbolic links, which resembles the profile layout where a list of derivations or store paths are installed.
 
diff --git a/doc/channels.chapter.md b/doc/channels.chapter.md
index 07a4e11ecdd3..567e2a14f7cb 100644
--- a/doc/channels.chapter.md
+++ b/doc/channels.chapter.md
@@ -1,4 +1,5 @@
 # How channels work {#how-channels-work}
+[]{#part-using} <!-- legacy anchor -->
 
 nixpkgs uses the [channels feature](https://nixos.org/nix/manual/#sec-channels) of nix.
 
diff --git a/doc/functions/library.md b/doc/functions/library.md
index c2f32e059794..14ed0cabf868 100644
--- a/doc/functions/library.md
+++ b/doc/functions/library.md
@@ -1,3 +1,4 @@
 # Nixpkgs Library Functions {#sec-functions-library}
+[]{#id-1.4} <!-- legacy anchor -->
 
 Nixpkgs provides a standard library at `pkgs.lib`, or through `import <nixpkgs/lib>`.
diff --git a/doc/getting-started/first-package.chapter.md b/doc/getting-started/first-package.chapter.md
index 7a4ce105d9a3..3241658a76fc 100644
--- a/doc/getting-started/first-package.chapter.md
+++ b/doc/getting-started/first-package.chapter.md
@@ -1,4 +1,5 @@
 # Package your first application {#chap-first-package}
+[]{#getting-started}
 
 Package an application with Nixpkgs by picking the build helper for its language and setting a few attributes.
 
diff --git a/doc/getting-started/getting-started.part.md b/doc/getting-started/getting-started.part.md
deleted file mode 100644
index 9b4512834e33..000000000000
--- a/doc/getting-started/getting-started.part.md
+++ /dev/null
@@ -1 +0,0 @@
-# Getting started {#getting-started}
diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index 8213f9efc568..5bce619ca686 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -1,4 +1,4 @@
-# Hooks reference {#chap-hooks}
+# Hooks {#chap-hooks}
 
 Nixpkgs has several hook packages that augment the stdenv phases.
 
diff --git a/doc/interoperability.md b/doc/interoperability.md
deleted file mode 100644
index ffa6a3479f25..000000000000
--- a/doc/interoperability.md
+++ /dev/null
@@ -1 +0,0 @@
-# Interoperability Standards {#part-interoperability}
diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
index 5e04ae9af1b4..61f9fd5efa3b 100644
--- a/doc/interoperability/cyclonedx.md
+++ b/doc/interoperability/cyclonedx.md
@@ -1,4 +1,5 @@
 # CycloneDX {#chap-interop-cyclonedx}
+[]{#part-interoperability} <!-- legacy anchor -->
 
 [OWASP](https://owasp.org/) [CycloneDX](https://cyclonedx.org/) is a Software [Bill of Materials](https://en.wikipedia.org/wiki/Bill_of_materials) (SBOM) standard.
 The standards described here are for including Nix specific information within SBOMs in a way that is interoperable with external SBOM tooling.
diff --git a/doc/interoperability/openxr.md b/doc/interoperability/openxr.md
index 186b06d38c03..603e3f4a7e83 100644
--- a/doc/interoperability/openxr.md
+++ b/doc/interoperability/openxr.md
@@ -1,4 +1,4 @@
-# OpenXR in NixOS
+# OpenXR {#chap-interop-openxr}
 
 OpenXR is a standard for eXtended Reality (XR) applications and drivers (providers).
 
diff --git a/doc/lib.md b/doc/lib.md
deleted file mode 100644
index 26b2ae25c97e..000000000000
--- a/doc/lib.md
+++ /dev/null
@@ -1 +0,0 @@
-# Nixpkgs `lib` {#id-1.4}
diff --git a/doc/nav.json b/doc/nav.json
index c3009b5681fe..5038d1d96395 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -9,10 +9,6 @@
       "id": "getting-started",
       "label": "Getting started",
       "children": [
-        {
-          "id": "index",
-          "file": "getting-started/getting-started.part.md"
-        },
         {
           "id": "first-package",
           "file": "getting-started/first-package.chapter.md"
@@ -27,10 +23,6 @@
       "id": "guides",
       "label": "Guides",
       "children": [
-        {
-          "id": "using-nixpkgs",
-          "file": "using-nixpkgs.md"
-        },
         {
           "id": "channels",
           "file": "channels.chapter.md"
@@ -55,10 +47,6 @@
           "id": "stdenv",
           "label": "Standard environment",
           "children": [
-            {
-              "id": "index",
-              "file": "stdenv.md"
-            },
             {
               "id": "stdenv",
               "file": "stdenv/stdenv.chapter.md"
@@ -292,18 +280,8 @@
           ]
         },
         {
-          "id": "toolchains",
-          "label": "Toolchains",
-          "children": [
-            {
-              "id": "index",
-              "file": "toolchains.md"
-            },
-            {
-              "id": "llvm",
-              "file": "toolchains/llvm.chapter.md"
-            }
-          ]
+          "id": "llvm",
+          "file": "toolchains/llvm.chapter.md"
         },
         {
           "id": "build-helpers",
@@ -337,10 +315,6 @@
               "id": "special",
               "label": "Special build helpers",
               "children": [
-                {
-                  "id": "index",
-                  "file": "build-helpers/special.md"
-                },
                 {
                   "id": "buildenv",
                   "file": "build-helpers/special/buildenv.section.md"
@@ -379,10 +353,6 @@
               "id": "images",
               "label": "Images",
               "children": [
-                {
-                  "id": "index",
-                  "file": "build-helpers/images.md"
-                },
                 {
                   "id": "appimagetools",
                   "file": "build-helpers/images/appimagetools.section.md"
@@ -411,7 +381,7 @@
             },
             {
               "id": "hooks",
-              "label": "Hooks reference",
+              "label": "Hooks",
               "children": [
                 {
                   "id": "index",
@@ -814,10 +784,6 @@
       "id": "reference",
       "label": "Reference",
       "children": [
-        {
-          "id": "lib",
-          "file": "lib.md"
-        },
         {
           "id": "functions",
           "file": "functions.md"
@@ -854,10 +820,6 @@
           "id": "interoperability",
           "label": "Interoperability Standards",
           "children": [
-            {
-              "id": "index",
-              "file": "interoperability.md"
-            },
             {
               "id": "cyclonedx",
               "file": "interoperability/cyclonedx.md"
diff --git a/doc/stdenv.md b/doc/stdenv.md
deleted file mode 100644
index 3a6dcb6034f3..000000000000
--- a/doc/stdenv.md
+++ /dev/null
@@ -1 +0,0 @@
-# Standard environment {#part-stdenv}
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 27c7e6112760..c8bb535b30d7 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1,4 +1,5 @@
 # The Standard Environment {#chap-stdenv}
+[]{#part-stdenv} <!-- legacy anchor -->
 
 The standard build environment in the Nix Packages collection provides an environment for building Unix packages that does a lot of common build tasks automatically. In fact, for Unix packages that use the standard `./configure; make; make install` build interface, you don’t need to write a build script at all; the standard environment does everything automatically. If `stdenv` doesn’t do what you need automatically, you can easily customise or override the various build phases.
 
@@ -1536,7 +1537,7 @@ Here are some more packages that provide a setup hook. Since the list of hooks i
 ### Other hooks {#stdenv-other-hooks}
 
 Many other packages provide hooks, that are not part of `stdenv`. You can find
-these in the [Hooks Reference](#chap-hooks).
+these in [](#chap-hooks).
 
 ### Compiler and Linker wrapper hooks {#compiler-linker-wrapper-hooks}
 
diff --git a/doc/toolchains.md b/doc/toolchains.md
deleted file mode 100644
index 0e733b18c329..000000000000
--- a/doc/toolchains.md
+++ /dev/null
@@ -1 +0,0 @@
-# Toolchains {#part-toolchains}
diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
index c0a5a668d936..653061492140 100644
--- a/doc/toolchains/llvm.chapter.md
+++ b/doc/toolchains/llvm.chapter.md
@@ -1,4 +1,5 @@
 # The LLVM Toolchain {#chap-toolchains}
+[]{#part-toolchains} <!-- legacy anchor -->
 
 LLVM is a target-independent optimizer and code generator and serves as the basis for many compilers such as Haskell's GHC, rustc, Zig, and many others. It forms the base tools for Apple's Darwin platform.
 
diff --git a/doc/using-nixpkgs.md b/doc/using-nixpkgs.md
deleted file mode 100644
index 4cd4adcf3076..000000000000
--- a/doc/using-nixpkgs.md
+++ /dev/null
@@ -1 +0,0 @@
-# Using Nixpkgs {#part-using}
diff --git a/lib/customisation.nix b/lib/customisation.nix
index b6c00d9ab8d1..c0f41db0ecba 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -761,7 +761,7 @@ rec {
   /**
     Define a `mkDerivation`-like function based on another `mkDerivation`-like function.
 
-    [`stdenv.mkDerivation`](#part-stdenv) gives access to
+    [`stdenv.mkDerivation`](#sec-using-stdenv) gives access to
     its final set of derivation attributes when it is passed a function,
     or when it is passed an overlay-style function in `overrideAttrs`.
 
