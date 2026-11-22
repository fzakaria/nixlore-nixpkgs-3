From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] con-leche: init at 0-unstable-2026-11-30 [WIP]
Date: Sun, 22 Nov 2026 17:56:21 +0000
Message-ID: <591796.patch.0fa13fc1dcfb@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/0fa13fc1dcfb5bdb6fac8ff5afcd4542457b7fb0
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/con-leche/lean-4.37.patch | 55 +++++++++++++++++++++++
 pkgs/by-name/co/con-leche/package.nix     | 36 +++++++++++++++
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/co/con-leche/lean-4.37.patch
 create mode 100644 pkgs/by-name/co/con-leche/package.nix

diff --git a/pkgs/by-name/co/con-leche/lean-4.37.patch b/pkgs/by-name/co/con-leche/lean-4.37.patch
new file mode 100644
index 000000000000..bb823fd0cd3f
--- /dev/null
+++ b/pkgs/by-name/co/con-leche/lean-4.37.patch
@@ -0,0 +1,55 @@
+diff --git a/ConLeche/Driver/CheckPool.lean b/ConLeche/Driver/CheckPool.lean
+index 748a6c85..911cdd5d 100644
+--- a/ConLeche/Driver/CheckPool.lean
++++ b/ConLeche/Driver/CheckPool.lean
+@@ -44,6 +44,11 @@ leave in count order, so the lane's lines count up by one whatever the schedulin
+ 
+ namespace ConLeche.Driver
+ 
++/-- Lean 4.37 removed core's `Inhabited (α → m α)`, which the `unsafe Runtime.markPersistent` terms
++below need: `unsafe` elaborates to an opaque constant of the term's type, here
++`{α : Type} → α → BaseIO α`, and opaque constants need an inhabitant. -/
++local instance {α : Type u} {m : Type u → Type v} [Monad m] : Inhabited (α → m α) := ⟨pure⟩
++
+ open ConLeche
+ 
+ /-- The records' frozen index, and the solution's environment and index if there is one: what
+diff --git a/ConLeche/Driver/OwnerParse.lean b/ConLeche/Driver/OwnerParse.lean
+index 30b7273c..6246dbae 100644
+--- a/ConLeche/Driver/OwnerParse.lean
++++ b/ConLeche/Driver/OwnerParse.lean
+@@ -89,6 +89,11 @@ namespace ConLeche.Driver.OwnerParse
+ 
+ open ConLeche ConLeche.Frontend
+ 
++/-- Lean 4.37 removed core's `Inhabited (α → m α)`, which the `unsafe Runtime.markPersistent` terms
++below need: `unsafe` elaborates to an opaque constant of the term's type, here
++`{α : Type} → α → BaseIO α`, and opaque constants need an inhabitant. -/
++local instance {α : Type u} {m : Type u → Type v} [Monad m] : Inhabited (α → m α) := ⟨pure⟩
++
+ /-- **The rounds parse's owners, started** (task #450): a window's rounds
+ on the owner threads, and the owners' stop.  `window g bs nxt` is
+ handed the next window (`nxt`, once read), which it gives the owners to
+diff --git a/ConLeche/Verify/Inductives/BlockShapeInv.lean b/ConLeche/Verify/Inductives/BlockShapeInv.lean
+index 0027051b..4324be65 100644
+--- a/ConLeche/Verify/Inductives/BlockShapeInv.lean
++++ b/ConLeche/Verify/Inductives/BlockShapeInv.lean
+@@ -38,6 +38,7 @@ theorem blockMemberCounts_length {nPd k nC : Nat} {names : List Name}
+     subst h; rfl
+   | cvT :: ts, m, nIdxs, h => by
+     rw [blockMemberCounts] at h
++    dsimp only at h
+     cases hc : blockCounts nPd k nC rs.length cvT
+         ((rs.find? fun q => recTargetOf names q.2.1 q.1.type == m).map
+           fun q => (q.1.name, q.2.1, q.2.2.1)) with
+diff --git a/lakefile.lean b/lakefile.lean
+index e261d21b..fca5b151 100644
+--- a/lakefile.lean
++++ b/lakefile.lean
+@@ -229,5 +229,5 @@ target libconleche_native pkg : FilePath := do
+ 
+ lean_lib ConLecheNative where
+   roots := #[`ConLeche.Kernel.NatHash]
+-  moreLinkObjs := #[libconleche_native]
++  -- Lean 4.37 ships lean4#16146: the runtime's own `lean_nat_big_hash` is linked instead.
+   precompileModules := true
diff --git a/pkgs/by-name/co/con-leche/package.nix b/pkgs/by-name/co/con-leche/package.nix
new file mode 100644
index 000000000000..57607bc38dd8
--- /dev/null
+++ b/pkgs/by-name/co/con-leche/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  leanPackages,
+  fetchFromGitHub,
+}:
+
+leanPackages.buildLakePackage {
+  pname = "con-leche";
+  version = "0-unstable-2026-11-30";
+
+  isLibrary = false;
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-leche";
+    # Make sure https://github.com/leanprover/con-leche/blob/${rev}/lean-toolchain matches our `lean4`
+    rev = "b39985264357084714510fb740b6bb1bd41d1e67";
+    hash = "sha256-gCXtBNrP+LjyOsCocu+sGzh3oyrw+vbU/GAZBhtNwAE=";
+  };
+
+  patches = [
+    ./lean-4.37.patch
+  ];
+
+  buildTargets = [ "con-leche" ];
+
+  meta = {
+    description = "External lean checker with a proof of consistency";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/leanprover/con-leche";
+    maintainers = with lib.maintainers; [
+      alejo7797
+      stephen-huan
+    ];
+  };
+}
