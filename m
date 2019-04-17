From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] make-derivation: inline isCross
Date: Wed, 17 Apr 2019 03:23:41 +0000
Message-ID: <59756.patch.b08de87a43d0@nixpkgs.nixlore.dev>
In-Reply-To: <59756@nixpkgs.nixlore.dev>
References: <59756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59756/commits/b08de87a43d047e128d419e40acf49be3e6684d5
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make isCross = stdenv.hostPlatform != stdenv.buildPlatform

This might be a little bit cheaper than redoing the comparison each
time.
---
 pkgs/stdenv/generic/make-derivation.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 417c10363b52..971556576f08 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -7,6 +7,8 @@ let
     # to build it. This is a bit confusing for cross compilation.
     inherit (stdenv) hostPlatform;
   };
+
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
 in rec {
   # `mkDerivation` wraps the builtin `derivation` function to
   # produce derivations that use this stdenv and its shell.
@@ -53,9 +55,7 @@ in rec {
       # Including it then would cause needless mass rebuilds.
       #
       # TODO(@Ericson2314): Make [ "build" "host" ] always the default.
-      configurePlatforms ? lib.optionals
-        (stdenv.hostPlatform != stdenv.buildPlatform)
-        [ "build" "host" ]
+      configurePlatforms ? lib.optionals isCross [ "build" "host" ]
 
     # TODO(@Ericson2314): Make unconditional / resolve #33599
     # Check phase
@@ -66,7 +66,7 @@ in rec {
     , doInstallCheck ? config.doCheckByDefault or false
 
     , # TODO(@Ericson2314): Make always true and remove
-      strictDeps ? stdenv.hostPlatform != stdenv.buildPlatform
+      strictDeps ? isCross
     , meta ? {}
     , passthru ? {}
     , pos ? # position used in error messages and for meta.position
@@ -91,8 +91,8 @@ in rec {
     let
       # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
       # no package has `doCheck = true`.
-      doCheck' = doCheck && stdenv.hostPlatform == stdenv.buildPlatform;
-      doInstallCheck' = doInstallCheck && stdenv.hostPlatform == stdenv.buildPlatform;
+      doCheck' = doCheck && !isCross;
+      doInstallCheck' = doInstallCheck && !isCross;
 
       separateDebugInfo' = separateDebugInfo && stdenv.hostPlatform.isLinux && !(stdenv.hostPlatform.useLLVM or false);
       outputs' = outputs ++ lib.optional separateDebugInfo' "debug";
@@ -188,7 +188,7 @@ in rec {
            "sandboxProfile" "propagatedSandboxProfile"])
         // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
           name = "${attrs.pname}-${attrs.version}";
-        } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {
+        } // (lib.optionalAttrs (isCross && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {
           # Fixed-output derivations like source tarballs shouldn't get a host
           # suffix. But we have some weird ones with run-time deps that are
           # just used for their side-affects. Those might as well since the
@@ -238,7 +238,7 @@ in rec {
           inherit doCheck doInstallCheck;
 
           inherit outputs;
-        } // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
+        } // lib.optionalAttrs isCross {
           cmakeFlags =
             (/**/ if lib.isString cmakeFlags then [cmakeFlags]
              else if cmakeFlags == null      then []
