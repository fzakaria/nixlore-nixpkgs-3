From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swiftPackages.swift-build: fix code signing on Darwin
Date: Sat, 19 Dec 2026 22:38:42 +0000
Message-ID: <604832.patch.54fa64c79604@nixpkgs.nixlore.dev>
In-Reply-To: <604832@nixpkgs.nixlore.dev>
References: <604832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604832/commits/54fa64c7960408c075179378d61e53396508ff2d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.3-Astra medium
---
 ...use-store-path-for-codesign-allocate.patch | 14 +++++++++++
 .../swift/by-name/sw/swift-build/package.nix  | 25 +++++++++++--------
 .../patches/0001-replace-impure-paths.patch   | 13 ++++++++--
 3 files changed, 40 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-build/0002-use-store-path-for-codesign-allocate.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/0002-use-store-path-for-codesign-allocate.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/0002-use-store-path-for-codesign-allocate.patch
new file mode 100644
index 000000000000..35e7b7c9ac0b
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/0002-use-store-path-for-codesign-allocate.patch
@@ -0,0 +1,14 @@
+Subject: [PATCH] Use the store path for codesign_allocate by default
+
+diff --git a/commands.cpp b/commands.cpp
+--- a/commands.cpp
++++ b/commands.cpp
+@@ -459,7 +459,7 @@
+     char **spawnArgs = toSpawnArgs(arguments);
+     const char *codesign_allocate = getenv("CODESIGN_ALLOCATE");
+     if (!codesign_allocate) {
+-        codesign_allocate = "codesign_allocate";
++        codesign_allocate = "@codesignAllocate@";
+     }
+
+     int spawn_result;
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index 19722f593035..bd1221f86b9e 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -40,8 +40,16 @@ let
     enableSourceKitLSP = false;
   };
 
+  # Swift Build sets CODESIGN_ALLOCATE, overriding sigtool's default path.
+  # FIXME: Split codesign_allocate out of cctools for other platforms.
+  codesignAllocate =
+    if stdenv.hostPlatform.isDarwin then
+      lib.getExe' cctools "codesign_allocate"
+    else
+      "codesign_allocate";
+
   # FIXME: Drop once `darwin.sigtool` has a new release.
-  sigtool = darwin.sigtool.overrideAttrs (old: {
+  sigtool = darwin.sigtool.overrideAttrs {
     version = "0.2.2-unstable-2026-10-14";
     src = fetchFromGitHub {
       owner = "nix-community";
@@ -49,15 +57,11 @@ let
       rev = "de5de43c5f8bd97bce4de4a8cfc1b3708074a2b2";
       hash = "sha256-VWe+SPQqDPtrAIZf1k6w5Eg4+ofAxlhr/qYCDxvpfOA=";
     };
-    patches = [ ./0001-Add-cstdint-header-for-GCC-16.patch ];
-    # FIXME: `codesign_allocate` should probably be split into its own package for portability purposes.
-    postPatch =
-      (old.postPatch or "")
-      + lib.optionalString stdenv.hostPlatform.isDarwin ''
-        substituteInPlace commands.cpp \
-          --replace-fail 'codesign_allocate = "codesign_allocate";' 'codesign_allocate = "${cctools}/bin/codesign_allocate";'
-      '';
-  });
+    patches = [
+      ./0001-Add-cstdint-header-for-GCC-16.patch
+      (replaceVars ./0002-use-store-path-for-codesign-allocate.patch { inherit codesignAllocate; })
+    ];
+  };
 in
 
 # Swift Build is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
@@ -85,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (llvmPackages) llvm;
       inherit (xcbuild) xcrun;
       inherit bashNonInteractive;
+      inherit codesignAllocate;
       inherit coreutils;
       inherit diffutils;
       inherit gnumake;
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
index 7d4b682662a6..97e6d623de2d 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/patches/0001-replace-impure-paths.patch
@@ -30,11 +30,11 @@ Subject: [PATCH 1/6] replace-impure-paths
  Sources/SWBTestSupport/TestWorkspaces.swift          |  4 ++--
  Sources/SWBTestSupport/Xcode.swift                   |  2 +-
  .../Specs/BuiltInCompilers.xcspec                    |  2 +-
- Sources/SWBUniversalPlatform/Specs/CodeSign.xcspec   |  2 +-
+ Sources/SWBUniversalPlatform/Specs/CodeSign.xcspec   |  4 ++--
  Sources/SWBUtil/PbxCp.swift                          | 12 ++++++------
  Sources/SWBUtil/Signatures.swift                     |  2 +-
  .../CoreQualificationTester.swift                    |  4 ++--
- 30 files changed, 53 insertions(+), 51 deletions(-)
+ 30 files changed, 54 insertions(+), 52 deletions(-)
 
 diff --git a/Plugins/run-xcodebuild/run-xcodebuild.swift b/Plugins/run-xcodebuild/run-xcodebuild.swift
 index 710a84a2..c83982de 100644
@@ -489,6 +489,15 @@ index 02ec3dd5..51629c96 100644
          // codesign is currently not safe to interrupt, tracked by 20712615.
          IsUnsafeToInterrupt = YES;
          CommandOutputParser = (
+@@ -27,7 +27,7 @@
+             ("()()(Usage: .+)",  emit-notice),
+         );
+         EnvironmentVariables = {
+-            CODESIGN_ALLOCATE = "codesign_allocate";
++            CODESIGN_ALLOCATE = "@codesignAllocate@";
+         };
+         Options = (
+             {   Name = CODE_SIGN_IDENTITY;
 diff --git a/Sources/SWBUtil/PbxCp.swift b/Sources/SWBUtil/PbxCp.swift
 index 5b083519..8774b88d 100644
 --- a/Sources/SWBUtil/PbxCp.swift
