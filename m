From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] lean4lean: init at 0-unstable-2026-09-09
Date: Sun, 22 Nov 2026 17:56:18 +0000
Message-ID: <591796.patch.d61a9c8a1622@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/d61a9c8a16226fba429214d8ec6602f061845d93
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/le/lean4lean/no-lean4export.patch | 38 +++++++++++++
 pkgs/by-name/le/lean4lean/package.nix         | 53 +++++++++++++++++++
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/le/lean4lean/no-lean4export.patch
 create mode 100644 pkgs/by-name/le/lean4lean/package.nix

diff --git a/pkgs/by-name/le/lean4lean/no-lean4export.patch b/pkgs/by-name/le/lean4lean/no-lean4export.patch
new file mode 100644
index 000000000000..de4598b250d5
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
+ rev = "nightly-testing"
+ 
+-[[require]]
+-name = "lean4export"
+-git = "https://github.com/leanprover/lean4export"
+-rev = "master"
+-
+ [[lean_lib]]
+ name = "Lean4Lean"
+ 
diff --git a/pkgs/by-name/le/lean4lean/package.nix b/pkgs/by-name/le/lean4lean/package.nix
new file mode 100644
index 000000000000..65766d67dd7f
--- /dev/null
+++ b/pkgs/by-name/le/lean4lean/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  leanPackages,
+  fetchpatch,
+  fetchFromGitHub,
+}:
+
+leanPackages.buildLakePackage {
+  pname = "lean4lean";
+  version = "0-unstable-2026-09-09";
+
+  isLibrary = false;
+
+  src = fetchFromGitHub {
+    # https://github.com/leanprover/lean4/blob/v4.36.0/src/CMakeLists.txt#L1045
+    owner = "Kha";
+    repo = "lean4lean";
+    tag = "lean4-bundle-4.35";
+    hash = "sha256-VTxvXgJrHeY4ZFRHuyCVFS+iMhTIgTn2h9CWK3BuA9k=";
+  };
+
+  patches = [
+    # Lean 4.36.0 compatibility patch missing from Kha's fork
+    (fetchpatch {
+      name = "lean-4.36.patch";
+      url = "https://github.com/digama0/lean4lean/commit/23fd0341e823a332ce5df21a1897c8afcbf34471.patch";
+      includes = [
+        "Lean4Lean/Environment/Basic.lean"
+        "Lean4Lean/Std/Basic.lean"
+      ];
+      hash = "sha256-ldNyRyU32ocGvd4Fw6BcNt+wndwaVXsB45GEAcnyw8E=";
+    })
+
+    # Avoid a dependency on `lean4export` now that its functionality is in the `LeanExport` core library
+    ./no-lean4export.patch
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
