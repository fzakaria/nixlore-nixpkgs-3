From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: Make `configurePlatforms` control env vars instead
Date: Wed, 24 Apr 2019 15:33:43 +0000
Message-ID: <60166.patch.6d7c5150419f@nixpkgs.nixlore.dev>
In-Reply-To: <60166@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166/commits/6d7c5150419fc2c1ce55d6e83164d100e10e8ed9
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we don't run the risk of stomping over non-autotools.
---
 pkgs/stdenv/generic/make-derivation.nix | 34 ++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 417c10363b52..37ca5fd94f61 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -53,9 +53,14 @@ in rec {
       # Including it then would cause needless mass rebuilds.
       #
       # TODO(@Ericson2314): Make [ "build" "host" ] always the default.
-      configurePlatforms ? lib.optionals
+      configurePlatforms ? [ "build" ] ++ lib.optional
         (stdenv.hostPlatform != stdenv.buildPlatform)
-        [ "build" "host" ]
+        "host"
+    , # By default we use env var, since this works for autoconf and won't mess
+      # up other build systems. But some of those other build systems also accept
+      # `--build` and `--host`, and those alone, and so we still have the
+      # `configureFlags` method too.
+      configurePlatformsMethod ? "env-vars"
 
     # TODO(@Ericson2314): Make unconditional / resolve #33599
     # Check phase
@@ -227,13 +232,30 @@ in rec {
           depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;
 
           # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
-          configureFlags = let inherit (lib) optional elem; in
+          configureFlags =
             (/**/ if lib.isString configureFlags then [configureFlags]
              else if configureFlags == null      then []
              else                                     configureFlags)
-            ++ optional (elem "build"  configurePlatforms) "--build=${stdenv.buildPlatform.config}"
-            ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"
-            ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
+            ++ lib.optionals (configurePlatformsMethod == "configure-flags") (lib.concatLists [
+                (lib.optional (lib.elem "build"  configurePlatforms) "--build=${stdenv.buildPlatform.config}")
+                (lib.optional (lib.elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}")
+                (lib.optional (lib.elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}")
+              ]);
+
+          # We use autoconf-style env vars not `--{build,host,arget}` configure
+          # flags to avoid interfering with packages that don't accept those.
+          build_alias =
+            if configurePlatformsMethod == "env-var" && lib.elem "build" configurePlatforms
+            then stdenv.buildPlatform.config
+            else null;
+          host_alias =
+            if configurePlatformsMethod == "env-var" && lib.elem "host" configurePlatforms
+            then stdenv.hostPlatform.config
+            else null;
+          target_alias =
+            if configurePlatformsMethod == "env-var" && lib.elem "target" configurePlatforms
+            then stdenv.targetPlatform.config
+            else null;
 
           inherit doCheck doInstallCheck;
 
