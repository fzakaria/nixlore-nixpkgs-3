From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig.fetchDeps: implement with lib.extendMkDerivation
Date: Mon, 21 Dec 2026 19:16:39 +0000
Message-ID: <605659.patch.c7b8a2f49da4@nixpkgs.nixlore.dev>
In-Reply-To: <605659@nixpkgs.nixlore.dev>
References: <605659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605659/commits/c7b8a2f49da4c75f950007bf7a25be8e91d596da
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it currently requires some ad-hoc overriding to make `fetchDeps` work
properly with e.g. a `patches` field, where someone might reasonably
want to `fetchDeps { inherit (finalAttrs) pname version src patches postPatch; hash = ""; }`
where `patches` and `postPatch` affect the `build.zig.zon` and thus the
output hash. it's *possible*-ish right now, but not pretty to do so. we
could add an ad-hoc `patches` and `postPatch` and
whatever-else-one-might-want override and then run `patchPhase` inside
the current `runCommand`, but that's a bit hacky; we don't want to
reinvent stdenv machinery.

instead, we can just use the tools we already have, i.e.
`lib.extendMkDerivation`, to do this work for us. that means we
automatically get all of the nice phase and overriding machinery of
`stdenv.mkDerivation` and maintain the same nice fetcher interface. for
another fetcher which uses the same pattern, see `fetchGoModules`.
---
 pkgs/development/compilers/zig/fetcher.nix | 91 +++++++++++++---------
 1 file changed, 54 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index 9624d5a8b13a..26cdec821886 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -1,41 +1,58 @@
 {
   lib,
   zig,
-  runCommand,
+  stdenvNoCC,
 }:
-{
-  pname,
-  version,
-  name ? "${pname}-${version}",
-  src,
-  fetchAll ? false,
-  hash ? lib.fakeHash,
-}:
-runCommand "${name}-zig-deps"
-  {
-    inherit src fetchAll;
-
-    nativeBuildInputs = [ zig ];
-
-    outputHashAlgo = if hash == "" then "sha256" else null;
-    outputHashMode = "recursive";
-    outputHash = hash;
-  }
-  (
-    ''
-      export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
-    ''
-    # work around: https://codeberg.org/ziglang/zig/issues/31964 and https://codeberg.org/ziglang/zig/issues/35264
-    # fixes builds for zig 0.16.0
-    + lib.optionalString (
-      lib.versions.majorMinor zig.version == "0.16"
-    ) "mkdir -p $ZIG_GLOBAL_CACHE_DIR/tmp\n"
-    + ''
-      runHook unpackPhase
-
-      cd $sourceRoot
-      zig build --fetch''${fetchAll:+=all}
-
-      mv $ZIG_GLOBAL_CACHE_DIR/p $out
-    ''
-  )
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [
+    "hash"
+    "fetchAll"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      version,
+      name ? "${pname}-${version}",
+      fetchAll ? false,
+      hash ? lib.fakeHash,
+      nativeBuildInputs ? [ ],
+      ...
+    }:
+    {
+      name = "${name}-zig-deps";
+
+      nativeBuildInputs = [ zig ] ++ nativeBuildInputs;
+
+      outputHashMode = "recursive";
+      outputHash = if hash == "" then lib.fakeHash else hash;
+
+      dontConfigure = true;
+      dontFixup = true;
+
+      buildPhase = ''
+        runHook preBuild
+
+        export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+
+        # work around: https://codeberg.org/ziglang/zig/issues/31964 and https://codeberg.org/ziglang/zig/issues/35264
+        # fixes builds for zig 0.16.0
+        ${lib.optionalString (lib.versions.majorMinor zig.version == "0.16") ''
+          mkdir -p "$ZIG_GLOBAL_CACHE_DIR/tmp"
+        ''}
+
+        zig build --fetch${lib.optionalString fetchAll "=all"}
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        mv "$ZIG_GLOBAL_CACHE_DIR/p" "$out"
+        runHook postInstall
+      '';
+    };
+}
