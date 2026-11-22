From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] lean4lean: init at 0-unstable-2026-11-20 [WIP]
Date: Sun, 22 Nov 2026 17:56:20 +0000
Message-ID: <591796.patch.be481444454d@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/be481444454d6898fd471021745366d845d273af
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4lean/lean-4.37.patch     | 102 ++++++++++++++++++
 pkgs/by-name/le/lean4lean/minimal-init.patch  |  11 ++
 .../by-name/le/lean4lean/no-lean4export.patch |  38 +++++++
 pkgs/by-name/le/lean4lean/package.nix         |  50 +++++++++
 4 files changed, 201 insertions(+)
 create mode 100644 pkgs/by-name/le/lean4lean/lean-4.37.patch
 create mode 100644 pkgs/by-name/le/lean4lean/minimal-init.patch
 create mode 100644 pkgs/by-name/le/lean4lean/no-lean4export.patch
 create mode 100644 pkgs/by-name/le/lean4lean/package.nix

diff --git a/pkgs/by-name/le/lean4lean/lean-4.37.patch b/pkgs/by-name/le/lean4lean/lean-4.37.patch
new file mode 100644
index 000000000000..6eadd9704a93
--- /dev/null
+++ b/pkgs/by-name/le/lean4lean/lean-4.37.patch
@@ -0,0 +1,102 @@
+diff --git a/Lean4Lean/Environment/Basic.lean b/Lean4Lean/Environment/Basic.lean
+index 4a203e0..f26842e 100644
+--- a/Lean4Lean/Environment/Basic.lean
++++ b/Lean4Lean/Environment/Basic.lean
+@@ -63,11 +63,12 @@ open private subsumesInfo Kernel.Environment.mk EnvironmentHeader.mk moduleNames
+   moduleNameMap parts toEffectiveImport getData? from Lean.Environment
+ 
+ def empty (mainModule : Name) (stage₁ := false) (trustLevel : UInt32 := 0) : Environment :=
++  let _ := stage₁ -- `ConstMap` no longer has stages
+   Kernel.Environment.mk
+-    (constants := { stage₁ })
++    (constants := {})
+     (quotInit := false)
+     (diagnostics := {})
+-    (const2ModIdx := {})
++    (importedExtraConsts := .empty)
+     (extensions := #[])
+     (irBaseExts := #[])
+     (extGens := #[])
+@@ -100,8 +101,8 @@ def finalizeImport (s : ImportState) (imports : Array Import) (mainModule : Name
+     return data
+   let numConsts := moduleData.foldl (init := 0) fun numConsts data => Id.run do
+     numConsts + data.constants.size
+-  let mut const2ModIdx := .emptyWithCapacity (capacity := numConsts)
+-  let mut constantMap := .emptyWithCapacity (capacity := numConsts)
++  let mut const2ModIdx : Std.HashMap Name ModuleIdx := .emptyWithCapacity (capacity := numConsts)
++  let mut constantMap : Std.HashMap Name ConstantInfo := .emptyWithCapacity (capacity := numConsts)
+   for h : modIdx in *...moduleData.size do
+     let data := moduleData[modIdx]
+     for cname in data.constNames, cinfo in data.constants do
+@@ -110,9 +111,9 @@ def finalizeImport (s : ImportState) (imports : Array Import) (mainModule : Name
+         constantMap := constantMap'
+         if let some cinfoPrev := cinfoPrev? then
+           -- Recall that the map has not been modified when `cinfoPrev? = some _`.
+-          if subsumesInfo constantMap cinfo cinfoPrev then
++          if subsumesInfo (constantMap[·]?) cinfo cinfoPrev then
+             constantMap := constantMap.insert cname cinfo
+-          else if !subsumesInfo constantMap cinfoPrev cinfo then
++          else if !subsumesInfo (constantMap[·]?) cinfoPrev cinfo then
+             throwAlreadyImported s const2ModIdx modIdx cname
+       const2ModIdx := const2ModIdx.insertIfNew cname modIdx
+     for cname in data.extraConstNames do
+@@ -121,12 +122,21 @@ def finalizeImport (s : ImportState) (imports : Array Import) (mainModule : Name
+   for _h : idx in [0:modules.size] do
+     let mod := modules[idx]
+     moduleName2Idx := moduleName2Idx.insert mod.module idx
++  -- Conflicts are ruled out above; a name declared by several modules keeps the index of the first
++  -- one and the `ConstantInfo` that won there.
++  let constants := ImportedConsts.mergeModuleTreesLazy
++    (moduleData.mapIdx fun modIdx data =>
++      (modIdx, data.constTrie?.getD (.ofArrays data.constNames data.constants)))
++    fun entries => entries[0]?.map fun (c, i) => (constantMap[c.name]?.getD c, i)
++  let importedExtraConsts := ImportedConsts.mergeModuleTreesLazy
++    (moduleData.mapIdx fun modIdx data =>
++      (modIdx, data.extraConstTrie?.getD (.ofNames data.extraConstNames)))
+ 
+   return Kernel.Environment.mk
+-    (constants := SMap.fromHashMap constantMap false)
++    (constants := { map₁ := constants })
+     (quotInit := !imports.isEmpty) -- We assume `Init.Prelude` initializes quotient module
+     (diagnostics := {})
+-    (const2ModIdx := const2ModIdx)
++    (importedExtraConsts := importedExtraConsts)
+     (extensions := #[])
+     (irBaseExts := #[])
+     (extGens := #[])
+diff --git a/Lean4Lean/Primitive.lean b/Lean4Lean/Primitive.lean
+index 9efd4cb..1882faf 100644
+--- a/Lean4Lean/Primitive.lean
++++ b/Lean4Lean/Primitive.lean
+@@ -404,7 +404,6 @@ which is all that separates `Nat.beq` from `Nat.ble`. -/
+ 
+ @[inline] def checkNatBLE (v : DefinitionVal) : M Unit := checkNatBoolCases v tru
+ 
+-open private Nat.bitwise._unary._proof_1 in Nat.bitwise._unary in
+ @[inline] def checkNatBitwise (v : DefinitionVal) : M Unit := do
+   let env ← getEnv
+   unless env.contains ``Nat && env.contains ``Bool && ok v do fail v
+@@ -424,7 +423,7 @@ open private Nat.bitwise._unary._proof_1 in Nat.bitwise._unary in
+     let b₁ := c.decide #[mod n two, one]
+     let b₂ := c.decide #[mod m two, one]
+     let r := mkApp2 ih (mkApp2 P.pack n' m')
+-      (mkApp3 q(Nat.bitwise._unary._proof_1) n m (.bvar 0))
++      (mkApp2 q(@Nat.bitwise_rec_lemma) n (.bvar 0))
+     bc.ite q(Nat) #[mkApp2 f b₁ b₂] (add (add r r) one) (add r r)
+ 
+ @[inline] def checkNatLAnd (v : DefinitionVal) : M Unit := do
+diff --git a/Lean4Lean/Replay.lean b/Lean4Lean/Replay.lean
+index b54da43..6f192ca 100644
+--- a/Lean4Lean/Replay.lean
++++ b/Lean4Lean/Replay.lean
+@@ -316,7 +316,9 @@ unsafe def replayFromFresh (module : Name)
+     (verbose := false) (compare := false) (decl : Option Name := none)
+     (fuel : Lean4Lean.FuelConfig := {}) : IO Nat := do
+   Lean.withImportModules #[module] {} (trustLevel := 0) fun env => do
+-    let ctx := { newConstants := env.constants.map₁, verbose, compare, checkQuot := false, fuel }
++    let newConstants := env.constants.map₁.foldl (init := ({} : Std.HashMap Name ConstantInfo))
++      fun m n ci => m.insert n ci
++    let ctx := { newConstants, verbose, compare, checkQuot := false, fuel }
+     -- `stage₁ := false` is very important here: while a declaration is being added
+     -- the environment is also held by the replay state, so the map is shared and `stage₁ := true`
+     -- would lead to quadratic performance.
diff --git a/pkgs/by-name/le/lean4lean/minimal-init.patch b/pkgs/by-name/le/lean4lean/minimal-init.patch
new file mode 100644
index 000000000000..2da1993a4581
--- /dev/null
+++ b/pkgs/by-name/le/lean4lean/minimal-init.patch
@@ -0,0 +1,11 @@
+diff --git a/lakefile.toml b/lakefile.toml
+index 8491b3d..14b4ae7 100644
+--- a/lakefile.toml
++++ b/lakefile.toml
+@@ -26,5 +26,6 @@ name = "Lean4Lean.Experimental"
+ globs = ["Lean4Lean.Experimental.+"]
+ 
+ [[lean_exe]]
++moreLinkArgs = ["-linitialize_minimal"]
+ name = "lean4lean"
+ root = "Main"
diff --git a/pkgs/by-name/le/lean4lean/no-lean4export.patch b/pkgs/by-name/le/lean4lean/no-lean4export.patch
new file mode 100644
index 000000000000..7649b0c9f41c
--- /dev/null
+++ b/pkgs/by-name/le/lean4lean/no-lean4export.patch
@@ -0,0 +1,38 @@
+diff --git a/Main.lean b/Main.lean
+index cb36926..c591061 100644
+--- a/Main.lean
++++ b/Main.lean
+@@ -5,7 +5,7 @@ Authors: Scott Morrison
+ -/
+ import Lean4Lean.Replay
+ import Lake.Load.Manifest
+-import Export.Parse
++import LeanExport.Parse
+ 
+ open Lean hiding Environment Exception
+ open Kernel Lean4Lean.Replay
+@@ -107,7 +107,7 @@ unsafe def main (args : List String) : IO UInt32 := do
+     let [inputPath] := args |
+       throw <| IO.userError s!"--import expect a single file"
+     let handle ← IO.FS.Handle.mk inputPath .read
+-    let solution ← Export.parseStream (.ofHandle handle)
++    let solution ← LeanExport.parseStream (.ofHandle handle)
+     let mut constMap := solution.constMap
+     -- Lean's kernel interprets just the addition of `Quot as adding all of these so adding them
+     -- multiple times leads to errors.
+diff --git a/lakefile.toml b/lakefile.toml
+index 82dfbdc..5e04ade 100644
+--- a/lakefile.toml
++++ b/lakefile.toml
+@@ -6,11 +6,6 @@ name = "batteries"
+ git = "https://github.com/leanprover-community/batteries"
+ rev = "v4.36.0"
+ 
+-[[require]]
+-scope = "leanprover"
+-name = "lean4export"
+-rev = "v4.36.0-rc1"
+-
+ [[lean_lib]]
+ name = "Lean4Lean"
+ 
diff --git a/pkgs/by-name/le/lean4lean/package.nix b/pkgs/by-name/le/lean4lean/package.nix
new file mode 100644
index 000000000000..b9c85798fa33
--- /dev/null
+++ b/pkgs/by-name/le/lean4lean/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  leanPackages,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+leanPackages.buildLakePackage {
+  pname = "lean4lean";
+  version = "0-unstable-2026-11-20";
+
+  isLibrary = false;
+
+  src = fetchFromGitHub {
+    # https://arena.lean-lang.org/checker/lean4lean/
+    owner = "digama0";
+    repo = "lean4lean";
+    rev = "932afa1419f8c9f21717cb01578cdd4d709df6be";
+    hash = "sha256-cGLV2rbX1NPpqxRkrCflgoerz0SspfnBtZ1dXn2HwAk=";
+  };
+
+  patches = [
+    ./lean-4.37.patch
+
+    # TODO: consider upstreaming these
+    ./minimal-init.patch
+    ./no-lean4export.patch
+    (fetchpatch {
+      name = "shrink-executable.patch";
+      url = "https://github.com/Kha/lean4lean/commit/62347c15f354a43f58b92dad0c58cd4670d78b49.patch";
+      hash = "sha256-eytRqPCOdBRq4/FWTb2pdafF7V7O7l5Q8G7KRXj20HE=";
+    })
+  ];
+
+  leanDeps = with leanPackages; [
+    batteries
+  ];
+
+  buildTargets = [ "lean4lean" ];
+
+  meta = {
+    description = "Lean 4 kernel / 'external checker' written in Lean 4";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/digama0/lean4lean";
+    maintainers = with lib.maintainers; [
+      alejo7797
+      stephen-huan
+    ];
+  };
+}
