From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] lean4: fix bv_decide, copy leanPackages.lean4's smoke test
Date: Thu, 12 Nov 2026 23:14:43 +0000
Message-ID: <587419.patch.f956d10655df@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/f956d10655dfba21499c6e8a0ac26199e848a92c
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231443.yitK_UYJxk3XlTBCsSg3E5S58wEwljmsFwIC0CDcag0@z>

---
 pkgs/by-name/le/lean4/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 28e5a564fade..25236fd0fa86 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -21,6 +21,7 @@
   python3,
   tzdata,
   versionCheckHook,
+  runCommand,
 
   # Official releases go up to `stage2`.  It should typically be enough to build `stage1`, but
   # obscure issues can arise if the checked-in `stage0` is not up-to-date.
@@ -116,7 +117,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
 
     "-DUSE_GITHASH=OFF"
-    "-DINSTALL_CADICAL=OFF"
     "-DINSTALL_LICENSE=OFF"
 
     # Better log output with a "dumb" terminal
@@ -173,15 +173,29 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postFixup = ''
-    # Replace the installed copy of `leantar` with a symlink.
+    # Replace the installed copies of `leantar` and `cadical` with symlinks
     ln -sf ${leangz}/bin/leantar $out/bin/leantar
+    ln -sf ${cadical'}/bin/cadical $out/bin/cadical
   '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+
   doInstallCheck = true;
 
+  passthru.tests.smoke =
+    runCommand "lean4-smoke-test" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+      ''
+        lean --stdin <<EOF
+        import Std
+        example : 1 + 1 = 2 := by decide
+        example : ∀ (x y : BitVec 8), x &&& y = y &&& x := by bv_decide
+        EOF
+
+        touch $out
+      '';
+
   meta = {
     description = "Automatic and interactive theorem prover";
     homepage = "https://leanprover.github.io/";
