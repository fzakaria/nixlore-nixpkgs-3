From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] lean4: wrap lake so it can compile C
Date: Thu, 12 Nov 2026 23:14:44 +0000
Message-ID: <587419.patch.a1c770abad65@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/a1c770abad65ac20e7fac280f3b137bd6e6b47a1
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231444.Z33gKGltGZofpegSU93rz56tMckg5eyfZpeE-fX3n3k@z>

> Since Lean 4.16.0, `lake` calls `LEAN_CC` directly instead of through
> `leanc`

With the current build, one sees the following:
```
$ lake new hello
$ cd hello
$ lake build
info: hello: no previous manifest, creating one from scratch
info: toolchain not updated; already up-to-date
✖ [3/8] Building Hello.Basic:c.o
trace: .> cc -c -o /.../hello/.lake/build/ir/Hello/Basic.c.o.export
/.../hello/.lake/build/ir/Hello/Basic.c -I
/nix/store/85v4i6rxg8wbcak3sr8g9k8kbp3mx9wk-lean4-4.35.0/include
-fstack-clash-protection -ffp-contract=off -fdata-sections
-ffunction-sections -fPIC -fvisibility=hidden
-Wno-unused-command-line-argument -O3 -DNDEBUG -DLEAN_EXPORTING
info: stderr:
could not execute external process 'cc'
error: external command 'cc' exited with code 255
```
---
 pkgs/by-name/le/lean4/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 25236fd0fa86..ca1ec5ff9e4c 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -176,6 +176,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Replace the installed copies of `leantar` and `cadical` with symlinks
     ln -sf ${leangz}/bin/leantar $out/bin/leantar
     ln -sf ${cadical'}/bin/cadical $out/bin/cadical
+
+    wrapProgram $out/bin/lake \
+      --set-default LEAN_CC ${stdenv.cc}/bin/cc \
+      --set-default LEAN_AR ${stdenv.cc.bintools.bintools}/bin/ar
   '';
 
   nativeInstallCheckInputs = [
@@ -193,6 +197,9 @@ stdenv.mkDerivation (finalAttrs: {
         example : ∀ (x y : BitVec 8), x &&& y = y &&& x := by bv_decide
         EOF
 
+        lake new hello
+        lake -d hello --no-ansi exe hello
+
         touch $out
       '';
 
