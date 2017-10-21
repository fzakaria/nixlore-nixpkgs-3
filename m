From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper: enable prefix override
Date: Sat, 21 Oct 2017 04:55:05 +0000
Message-ID: <30632.patch.9970bf022f04@nixpkgs.nixlore.dev>
In-Reply-To: <30632@nixpkgs.nixlore.dev>
References: <30632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30632/commits/9970bf022f0404bc698d7608188bfaaf52258355
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows setting specific prefix for C compiler targets.  This can be
useful when multiple compilers should be available side-by-side; the
default wrapper operation creates '${out}/bin/cc' and
'${out}/bin/c++', generating a prefix only when the targetPlatform is
different.  The new optional 'overridePrefix' parameter allows a
specific prefix (e.g. llvm and gcc could be used side-by-side by
building llvm with 'overridePrefix="llvm"' to subsequently invoke it
as 'llvmcc'.
---
 pkgs/build-support/cc-wrapper/default.nix |  7 +++++--
 pkgs/top-level/all-packages.nix           | 19 ++++++++++---------
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 489fb02dcb5d..86a8bb0c3448 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -11,6 +11,7 @@
 , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
 , buildPackages ? {}
 , useMacosReexportHack ? false
+, overridePrefix ? ""
 }:
 
 with stdenvNoCC.lib;
@@ -32,8 +33,10 @@ let
   #
   # TODO(@Ericson2314) Make unconditional, or optional but always true by
   # default.
-  prefix = stdenv.lib.optionalString (targetPlatform != hostPlatform)
-                                     (targetPlatform.config + "-");
+  prefix = if overridePrefix != ""
+           then overridePrefix
+           else stdenv.lib.optionalString (targetPlatform != hostPlatform)
+                                          (targetPlatform.config + "-");
 
   ccVersion = (builtins.parseDrvName cc.name).version;
   ccName = (builtins.parseDrvName cc.name).name;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49fb69b9e3d0..3d434c8cd97d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6314,17 +6314,18 @@ with pkgs;
 
   wla-dx = callPackage ../development/compilers/wla-dx { };
 
-  wrapCCWith = { name ? "", cc, libc, extraBuildCommands ? "" }: ccWrapperFun rec {
-    nativeTools = targetPlatform == hostPlatform && stdenv.cc.nativeTools or false;
-    nativeLibc = targetPlatform == hostPlatform && stdenv.cc.nativeLibc or false;
-    nativePrefix = stdenv.cc.nativePrefix or "";
-    noLibc = !nativeLibc && (libc == null);
+  wrapCCWith = { name ? "", cc, libc, extraBuildCommands ? "", overridePrefix ? "" }:
+    ccWrapperFun rec {
+      nativeTools = targetPlatform == hostPlatform && stdenv.cc.nativeTools or false;
+      nativeLibc = targetPlatform == hostPlatform && stdenv.cc.nativeLibc or false;
+      nativePrefix = stdenv.cc.nativePrefix or "";
+      noLibc = !nativeLibc && (libc == null);
 
-    isGNU = cc.isGNU or false;
-    isClang = cc.isClang or false;
+      isGNU = cc.isGNU or false;
+      isClang = cc.isClang or false;
 
-    inherit name cc libc extraBuildCommands;
-  };
+      inherit name cc libc extraBuildCommands overridePrefix;
+    };
 
   ccWrapperFun = callPackage ../build-support/cc-wrapper;
 
