From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] stdenv: Make `configurePlatforms` control env vars instead
Date: Tue, 07 Aug 2018 00:02:32 +0000
Message-ID: <44583.patch.64235cc19e68@nixpkgs.nixlore.dev>
In-Reply-To: <44583@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583/commits/64235cc19e685565146c64a3375dcc0366f3949f
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we don't run the risk of stomping over non-autotools.
---
 pkgs/stdenv/generic/make-derivation.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 48ee68f4c00c..2466c1736f58 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -45,9 +45,9 @@ rec {
       # Including it then would cause needless mass rebuilds.
       #
       # TODO(@Ericson2314): Make [ "build" "host" ] always the default.
-      configurePlatforms ? lib.optionals
+      configurePlatforms ? [ "build" ] ++ lib.optional
         (stdenv.hostPlatform != stdenv.buildPlatform)
-        [ "build" "host" ]
+        "host"
 
     # TODO(@Ericson2314): Make unconditional / resolve #33599
     # Check phase
@@ -203,14 +203,16 @@ rec {
           propagatedBuildInputs       = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
           depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;
 
-          # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
-          configureFlags = let inherit (lib) optional elem; in
-            (/**/ if lib.isString configureFlags then [configureFlags]
-             else if configureFlags == null      then []
-             else                                     configureFlags)
-            ++ optional (elem "build"  configurePlatforms) "--build=${stdenv.buildPlatform.config}"
-            ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"
-            ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
+          configureFlags = assert lib.isList configureFlags; configureFlags;
+
+          # We use autoconf-style env vars not `--{build,host,arget}` configure
+          # flags to avoid interfering with packages that don't accept those.
+        } // lib.optionalAttrs (lib.elem "build" configurePlatforms) {
+          build_alias = stdenv.buildPlatform.config;
+        } // lib.optionalAttrs (lib.elem "host" configurePlatforms) {
+          host_alias = stdenv.hostPlatform.config;
+        } // lib.optionalAttrs (lib.elem "target" configurePlatforms) {
+          target_alias = stdenv.targetPlatform.config;
 
         } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != []) {
           NIX_HARDENING_ENABLE = enabledHardeningOptions;
