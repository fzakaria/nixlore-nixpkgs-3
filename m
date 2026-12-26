From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc912: fix cross build picking up target libffi
Date: Sat, 26 Dec 2026 20:52:32 +0000
Message-ID: <607766.patch.331a34368b71@nixpkgs.nixlore.dev>
In-Reply-To: <607766@nixpkgs.nixlore.dev>
References: <607766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607766/commits/331a34368b71a87ca5154339f73dd743370f24aa
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.haskell.org/ghc/ghc/-/issues/28053
---
 .../compilers/ghc/common-hadrian.nix           | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 16d240181091..e64802f0c20e 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -328,6 +328,24 @@
         ./ghc-define-undefined-elf-st-visibility.patch
       ]
 
+      # Fixes cross-compilation, 9.12 won't get this fix
+      # https://gitlab.haskell.org/ghc/ghc/-/issues/28053 krank:ignore-line
+      ++
+        lib.optionals
+          (
+            !lib.systems.equals stdenv.hostPlatform stdenv.targetPlatform
+            && lib.versionAtLeast version "9.12"
+            && lib.versionOlder version "9.14"
+          )
+          [
+            (fetchpatch {
+              name = "ghc-hadrian-no-target-libffi-for-cross-stage0-ghci.patch";
+              url = "https://gitlab.haskell.org/ghc/ghc/-/commit/1aec3d6821b971196b045f320224a735dc5b86ec.patch";
+              includes = [ "hadrian/src/Settings/Packages.hs" ];
+              hash = "sha256-nJaE2nfNbkQmFv1yKT+/ZFtgMMlEY/XIiDwS1VfQz1o=";
+            })
+          ]
+
       # Fix docs build with Sphinx >= 9 https://gitlab.haskell.org/ghc/ghc/-/issues/26810
       ++ lib.optionals (lib.versionOlder version "9.12.4" || version == "9.14.1") [
         ./ghc-9.6-or-later-docs-sphinx-9.patch
