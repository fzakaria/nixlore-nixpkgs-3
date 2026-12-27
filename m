From: "vringar" <git@zabka.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ghidra-extensions: share the platform directory names
Date: Sun, 27 Dec 2026 15:53:12 +0000
Message-ID: <608110.patch.dd2e979c561e@nixpkgs.nixlore.dev>
In-Reply-To: <608110@nixpkgs.nixlore.dev>
References: <608110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608110/commits/dd2e979c561e6d90bb271f9ffad6a40688bde8f5
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/gh/ghidra/build-extension.nix          | 10 +++++++++-
 pkgs/by-name/gh/ghidra/extensions.nix               |  1 +
 pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix |  8 ++------
 pkgs/by-name/gh/ghidra/extensions/kuna/default.nix  |  7 +------
 4 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gh/ghidra/build-extension.nix b/pkgs/by-name/gh/ghidra/build-extension.nix
index 4dc279fef58a..caa090c5ca05 100644
--- a/pkgs/by-name/gh/ghidra/build-extension.nix
+++ b/pkgs/by-name/gh/ghidra/build-extension.nix
@@ -23,6 +23,14 @@ let
       platforms = oldMeta.platforms or ghidra.meta.platforms;
     };
 
+  # Names of the os/ subdirectories Ghidra searches for native binaries, see
+  # Ghidra/Framework/Generic/src/main/java/ghidra/framework/Platform.java
+  ghidraPlatforms = {
+    x86_64-linux = "linux_x86_64";
+    aarch64-linux = "linux_arm_64";
+    aarch64-darwin = "mac_arm_64";
+  };
+
   buildGhidraExtension = lib.extendMkDerivation {
     constructDrv = stdenv.mkDerivation;
     extendDrvArgs =
@@ -111,5 +119,5 @@ let
   };
 in
 {
-  inherit buildGhidraExtension buildGhidraScripts;
+  inherit buildGhidraExtension buildGhidraScripts ghidraPlatforms;
 }
diff --git a/pkgs/by-name/gh/ghidra/extensions.nix b/pkgs/by-name/gh/ghidra/extensions.nix
index 74562c865cfb..bf248f82e52c 100644
--- a/pkgs/by-name/gh/ghidra/extensions.nix
+++ b/pkgs/by-name/gh/ghidra/extensions.nix
@@ -10,6 +10,7 @@ lib.makeScope newScope (self: {
   inherit (callPackage ./build-extension.nix { inherit ghidra; })
     buildGhidraExtension
     buildGhidraScripts
+    ghidraPlatforms
     ;
 
   findcrypt = self.callPackage ./extensions/findcrypt { };
diff --git a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
index f839d89c3c1a..79722a79ecd1 100644
--- a/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/kaiju/default.nix
@@ -3,17 +3,13 @@
   stdenv,
   fetchFromGitHub,
   buildGhidraExtension,
+  ghidraPlatforms,
   z3,
   gradle,
 }:
 let
   ghidraPlatformName =
-    {
-      x86_64-linux = "linux_x86_64";
-      aarch64-linux = "linux_arm_64";
-      aarch64-darwin = "mac_arm_64";
-    }
-    .${stdenv.hostPlatform.system}
+    ghidraPlatforms.${stdenv.hostPlatform.system}
       or (throw "${stdenv.hostPlatform.system} is an unsupported platform");
 
   z3_lib = (
diff --git a/pkgs/by-name/gh/ghidra/extensions/kuna/default.nix b/pkgs/by-name/gh/ghidra/extensions/kuna/default.nix
index d9b168a42db0..e4423b89d580 100644
--- a/pkgs/by-name/gh/ghidra/extensions/kuna/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/kuna/default.nix
@@ -2,15 +2,10 @@
   stdenv,
   rustPlatform,
   buildGhidraExtension,
+  ghidraPlatforms,
   kuna,
 }:
 let
-  ghidraPlatforms = {
-    x86_64-linux = "linux_x86_64";
-    aarch64-linux = "linux_arm_64";
-    aarch64-darwin = "mac_arm_64";
-  };
-
   backend = rustPlatform.buildRustPackage {
     pname = "kuna-ghidra";
     inherit (kuna)
