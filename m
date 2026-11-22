From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] lean4lean: init at 0-unstable-2026-11-20 [WIP]
Date: Sun, 22 Nov 2026 17:56:20 +0000
Message-ID: <591796.patch.9bed02fd11a9@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/9bed02fd11a9ef74dae073889d10f46316da7af9
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/le/lean4lean/no-lean4export.patch | 38 ++++++++++++++++++
 pkgs/by-name/le/lean4lean/package.nix         | 40 +++++++++++++++++++
 2 files changed, 78 insertions(+)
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
index 000000000000..072f37293ffd
--- /dev/null
+++ b/pkgs/by-name/le/lean4lean/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  leanPackages,
+  fetchFromGitHub,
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
+    ./no-lean4export.patch # TODO: consider upstreaming this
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
