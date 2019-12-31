From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] stdenv.mkDerivation: add support for env attrset
Date: Tue, 31 Dec 2019 07:29:36 +0000
Message-ID: <76732.patch.610c73c7ab7d@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732/commits/610c73c7ab7d069b5ce708952c89eaea31e7aefe
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `__structuredAttrs`, we want to distinguish regular structured variables
from string-coercible variables that will be exported to the environment.
The environment variables will be passed to `mkDerivation` as attributes
of the `env` attribute set.

To lower the review workload of the `__structuredAttrs` PR, we have decided
to make the `env` mechanism available as a vanguard. Until the support for
`__structuredAttrs` is implemented, the content of the `env` attrset will
be merged into the attrset passed to `mkDerivation`.

The content of the attributes in `env` is checked for validity and conflicts
with the rest of `mkDerivation` attributes. The current mechanism should
produce the same derivations as the original, thus require no rebuilds.

This change is backwards compatible for now, as Nix does not allow attrsets
to be passed to derivation without `__structuredAttrs` enabled, and the current
mechanism handles the non-attrsets as before. We reserve the right to require
`env` to be attrset in the future.
---
 pkgs/stdenv/generic/make-derivation.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a11b280b047e..0db49b34498d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -88,6 +88,8 @@ in rec {
 
     , patches ? []
 
+    , env ? {}
+
     , ... } @ attrs:
 
     let
@@ -182,11 +184,12 @@ in rec {
 
       derivationArg =
         (removeAttrs attrs
-          ["meta" "passthru" "pos"
+          (["meta" "passthru" "pos"
            "checkInputs" "installCheckInputs"
            "__darwinAllowLocalNetworking"
            "__impureHostDeps" "__propagatedImpureHostDeps"
-           "sandboxProfile" "propagatedSandboxProfile"])
+           "sandboxProfile" "propagatedSandboxProfile"]
+           ++ lib.optional (lib.isAttrs env) "env"))
         // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
           name = "${attrs.pname}-${attrs.version}";
         } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {
@@ -310,6 +313,16 @@ in rec {
                        else true);
         };
 
+      checkedEnv = let
+        envNames = lib.attrNames env;
+        drvNames = lib.attrNames derivationArg;
+        isInvalidName = n: let v = env.${n}; in !(lib.isString v || lib.isBool v || lib.isInt v);
+        withType = n: let t = builtins.typeOf env.${n}; in "${n} (${t})";
+      in
+        assert lib.assertMsg (lib.mutuallyExclusive envNames drvNames) "The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: ${lib.concatStringsSep ", " (lib.intersectLists envNames drvNames)}";
+        assert lib.assertMsg (!lib.any isInvalidName envNames) "The ‘env’ attribute set can only contain string, boolean or integer attributes. The following attributes are of different type: ${lib.concatStringsSep ", " (map withType (lib.filter isInvalidName envNames))}";
+        env;
+
     in
 
       lib.extendDerivation
@@ -322,6 +335,6 @@ in rec {
          # should be made available to Nix expressions using the
          # derivation (e.g., in assertions).
          passthru)
-        (derivation derivationArg);
+        (derivation (derivationArg // lib.optionalAttrs (lib.isAttrs env) checkedEnv));
 
 }
