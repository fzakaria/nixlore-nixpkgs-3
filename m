From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] fixup! stdenv.mkDerivation: add support for env attrset
Date: Tue, 31 Dec 2019 07:29:59 +0000
Message-ID: <76732.patch.ea3e01557f3c@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732/commits/ea3e01557f3c1bd12d3d7fc995e818bdc21b02ac
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 0db49b34498d..87f8e54a601b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -316,12 +316,11 @@ in rec {
       checkedEnv = let
         envNames = lib.attrNames env;
         drvNames = lib.attrNames derivationArg;
-        isInvalidName = n: let v = env.${n}; in !(lib.isString v || lib.isBool v || lib.isInt v);
-        withType = n: let t = builtins.typeOf env.${n}; in "${n} (${t})";
       in
         assert lib.assertMsg (lib.mutuallyExclusive envNames drvNames) "The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: ${lib.concatStringsSep ", " (lib.intersectLists envNames drvNames)}";
-        assert lib.assertMsg (!lib.any isInvalidName envNames) "The ‘env’ attribute set can only contain string, boolean or integer attributes. The following attributes are of different type: ${lib.concatStringsSep ", " (map withType (lib.filter isInvalidName envNames))}";
-        env;
+        lib.mapAttrs
+          (n: v: assert lib.assertMsg (lib.isString v || lib.isBool v || lib.isInt v) "The ‘env’ attribute set can only contain string, boolean or integer attributes. The ‘${n}’ attribute is of type ${builtins.typeOf v}."; v)
+          env;
 
     in
 
@@ -329,7 +328,7 @@ in rec {
         validity.handled
         ({
            overrideAttrs = f: mkDerivation (attrs // (f attrs));
-           inherit meta passthru;
+           inherit meta passthru env;
          } //
          # Pass through extra attributes that are not inputs, but
          # should be made available to Nix expressions using the
