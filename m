From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: Begin moving to buildSystem parameter, away from crossSystem
Date: Wed, 21 Nov 2018 10:18:36 +0000
Message-ID: <50875.patch.48292eb292c6@nixpkgs.nixlore.dev>
In-Reply-To: <50875@nixpkgs.nixlore.dev>
References: <50875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50875/commits/48292eb292c618a121d0c118e0af07796e760e9d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pair of hostSystem and buildSystem is a better abstraction than
localSystem and crossSystem.
The reason is that the latter definitions are optimized for the
build *process* rather than the build *result*. Let me explain:

In a declarative system, we care more about the result than the
process, and the only useful property of the result is *hostSystem*.
Knowing hostSystem, the only other piece of information we need
in order to derive the previous attributes is *buildSystem*, which
is extrinsic to the *result* and can typically be forgotten.
---
 pkgs/top-level/default.nix | 72 ++++++++++++++++++++++++++++++++++----
 1 file changed, 65 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index da7fc1bed34c..038dba2cb7fe 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -17,15 +17,24 @@
    evaluation is taking place, and the configuration from environment variables
    or dot-files. */
 
-{ # The system packages will be built on. See the manual for the
-  # subtle division of labor between these two `*System`s and the three
-  # `*Platform`s.
-  localSystem
-
-, # The system packages will ultimately be run on. Null if the two should be the
-  # same.
+{ # DEPRECATED:
+  # If not cross-compiling, pass the localSystem as hostSystem.
+  # If cross-compiling, pass the localSystem argument as buildSystem.
+  localSystem ? null
+
+, # DEPRECATED:
+  # If cross-compiling, pass the argument as hostSystem.
+  # Otherwise, omit or null buildSystem.
   crossSystem ? null
 
+  # The system that the packages will ultimately run on
+, hostSystem ? null
+
+  # The system that will build the packages. Omit or null to build on
+  # the host architecture.  See the manual for the subtle division of
+  # labor between these two `*System`s and the three `*Platform`s.
+, buildSystem ? null
+
 , # Allow a configuration attribute set to be passed in as an argument.
   config ? {}
 
@@ -38,6 +47,55 @@
   stdenvStages ? import ../stdenv
 } @ args:
 
+# Begin conversion from new params to legacy params
+let
+  _localSystem = localSystem;
+  _crossSystem = crossSystem;
+  _hostSystem = hostSystem;
+  _buildSystem = buildSystem;
+  _args = args;
+in let
+  _isUsingLegacyParams = _localSystem != null || _crossSystem != null;
+  isUsingLegacyParams =
+    if _isUsingLegacyParams && (_buildSystem != null || _hostSystem != null)
+    then builtins.abort "You must specify either hostSystem (and optionally buildSystem) or localSystem (and optionally crossSystem)"
+    else _isUsingLegacyParams;
+  isCross = _crossSystem != null || _buildSystem != null;
+
+  crossSystem =
+    if isUsingLegacyParams
+    then _crossSystem
+    else if isCross
+      then _hostSystem
+      else null;
+
+  localSystem =
+    if isUsingLegacyParams
+    then _localSystem
+    else if isCross
+      then _buildSystem
+      else _hostSystem;
+
+  hostSystem =
+    if isUsingLegacyParams
+    then if isCross
+      then _crossSystem
+      else _localSystem
+    else _hostSystem;
+
+  buildSystem =
+    if isUsingLegacyParams
+    then if isCross
+      then _localSystem
+      else null
+    else _buildSystem;
+
+  args = _args // {
+    inherit localSystem crossSystem hostSystem buildSystem;
+  };
+in
+# End conversion from new params to legacy params
+
 let # Rename the function arguments
   configExpr = config;
   crossSystem0 = crossSystem;
