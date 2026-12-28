From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] haskell.compiler.ghc912: always apply cross fix for libffi issue
Date: Mon, 28 Dec 2026 03:20:50 +0000
Message-ID: <608326.patch.33cd499accd4@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/33cd499accd45e54e05056c301efa589d2e03915
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032050.SpddDLG5ezDmFx62lJSvKbBkm70I0tt6J8d_n6fAJvc@z>

---
 .../compilers/ghc/common-hadrian.nix          | 23 +++++++------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index e64802f0c20e..fe578842d48e 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -330,21 +330,14 @@
 
       # Fixes cross-compilation, 9.12 won't get this fix
       # https://gitlab.haskell.org/ghc/ghc/-/issues/28053 krank:ignore-line
-      ++
-        lib.optionals
-          (
-            !lib.systems.equals stdenv.hostPlatform stdenv.targetPlatform
-            && lib.versionAtLeast version "9.12"
-            && lib.versionOlder version "9.14"
-          )
-          [
-            (fetchpatch {
-              name = "ghc-hadrian-no-target-libffi-for-cross-stage0-ghci.patch";
-              url = "https://gitlab.haskell.org/ghc/ghc/-/commit/1aec3d6821b971196b045f320224a735dc5b86ec.patch";
-              includes = [ "hadrian/src/Settings/Packages.hs" ];
-              hash = "sha256-nJaE2nfNbkQmFv1yKT+/ZFtgMMlEY/XIiDwS1VfQz1o=";
-            })
-          ]
+      ++ lib.optionals (lib.versionAtLeast version "9.12" && lib.versionOlder version "9.14") [
+        (fetchpatch {
+          name = "ghc-hadrian-no-target-libffi-for-cross-stage0-ghci.patch";
+          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/1aec3d6821b971196b045f320224a735dc5b86ec.patch";
+          includes = [ "hadrian/src/Settings/Packages.hs" ];
+          hash = "sha256-nJaE2nfNbkQmFv1yKT+/ZFtgMMlEY/XIiDwS1VfQz1o=";
+        })
+      ]
 
       # Fix docs build with Sphinx >= 9 https://gitlab.haskell.org/ghc/ghc/-/issues/26810
       ++ lib.optionals (lib.versionOlder version "9.12.4" || version == "9.14.1") [
