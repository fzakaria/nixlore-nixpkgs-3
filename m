From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: improvements
Date: Sat, 10 Oct 2015 18:22:19 +0000
Message-ID: <10308.patch.fc57fd36345b@nixpkgs.nixlore.dev>
In-Reply-To: <10308@nixpkgs.nixlore.dev>
References: <10308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10308/commits/fc57fd36345bb0480ebdec212c734ce08df28c01
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the possibility to specify arbitrary arguments
(same as with other derivation helpers).

This allows one to use a buildEnv helper to define a
package.

Tests:

 -  Using fixed attribute throws an error.
 -  Using an arbitrary attribute such as `nativeBuildInputs`,
    `meta`, `dontPatchELF` or `dontStrip` work fine.
---
 pkgs/build-support/buildenv/default.nix | 46 +++++++++++++++++--------
 pkgs/top-level/all-packages.nix         |  2 +-
 2 files changed, 33 insertions(+), 15 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 8cbf0dc6c8e4..36a791d73af2 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -2,9 +2,10 @@
 # a fork of the buildEnv in the Nix distribution.  Most changes should
 # eventually be merged back into the Nix distribution.
 
-{ perl, runCommand }:
+{ lib, perl, runCommand }:
 
-{ name
+args@ { 
+  name
 
 , # The manifest file (if any).  A symlink $out/manifest will be
   # created to it.
@@ -31,17 +32,34 @@
   buildInputs ? []
 
 , passthru ? {}
+
+, ...
 }:
 
-runCommand name
-  { inherit manifest ignoreCollisions passthru pathsToLink extraPrefix postBuild buildInputs;
-    pkgs = builtins.toJSON (map (drv: {
-      paths = [ drv ]; # FIXME: handle multiple outputs
-      priority = drv.meta.priority or 5;
-    }) paths);
-    preferLocalBuild = true;
-  }
-  ''
-    ${perl}/bin/perl -w ${./builder.pl}
-    eval "$postBuild"
-  ''
+with lib;
+
+let
+  fixedAttrs = [ "preferLocalBuild" "buildCommand" ];
+  handledAttrs = 
+    [ "manifest" "paths" "ignoreCollisions" "passthru"
+      "pathsToLink" "extraPrefix" "postBuild" "buildInputs" ];
+
+  additionalAttrsSet = removeAttrs args handledAttrs;
+  erroneousAttrs = filter (x: hasAttr x additionalAttrsSet) fixedAttrs;
+in
+
+if (0 != length erroneousAttrs) then
+  throw "Attributes: \{ ${concatStrings (intersperse "," erroneousAttrs)} \} should not be used as input."
+else 
+  runCommand name
+   ({ inherit manifest ignoreCollisions passthru pathsToLink extraPrefix postBuild buildInputs;
+      pkgs = builtins.toJSON (map (drv: {
+        paths = [ drv ]; # FIXME: handle multiple outputs
+        priority = drv.meta.priority or 5;
+      }) paths);
+      preferLocalBuild = true;
+    } // additionalAttrsSet)
+    ''
+      ${perl}/bin/perl -w ${./builder.pl}
+      eval "$postBuild"
+    ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc23651adc2b..0852521a22d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -261,7 +261,7 @@ let
     { substitutions = { inherit autoconf automake gettext libtool; }; }
     ../build-support/setup-hooks/autoreconf.sh;
 
-  buildEnv = callPackage ../build-support/buildenv {};
+  buildEnv = callPackage ../build-support/buildenv { inherit lib; };
 
   buildFHSEnv = callPackage ../build-support/build-fhs-chrootenv/env.nix {
     nixpkgs      = pkgs;
