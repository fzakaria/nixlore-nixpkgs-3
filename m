From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic: preserve the MinGW target triple and toolchain
Date: Sat, 19 Dec 2026 17:36:00 +0000
Message-ID: <604739.patch.5a7850356649@nixpkgs.nixlore.dev>
In-Reply-To: <604739@nixpkgs.nixlore.dev>
References: <604739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604739/commits/5a7850356649e6903cf355a13965977a39017252
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reconstructing the target triple replaces -mingw32 with -windows-gnu,
which config.sub rejects. It also loses the selected C runtime and
compiler.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/test/top-level/default.nix | 12 ++++++++++++
 pkgs/top-level/stage.nix        | 13 ++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index cba4ad12a364..27fb8400b341 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -116,6 +116,18 @@ lib.recurseIntoAttrs {
     assert crossPkgs.stdenv.buildPlatform != crossPkgs.stdenv.hostPlatform;
     pkgs.emptyFile;
 
+  pkgsStaticPreservesMinGW =
+    let
+      crossSystem = lib.systems.examples.mingw-ucrt-x86_64-llvm;
+      cross = nixpkgsFun {
+        localSystem.system = "x86_64-linux";
+        inherit crossSystem;
+      };
+      expected = cross.lib.systems.elaborate (crossSystem // { isStatic = true; });
+    in
+    assert lib.systems.equals cross.pkgsStatic.stdenv.hostPlatform expected;
+    pkgs.emptyFile;
+
   massRebuildVariantComposition =
     let
       variants = [
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e42a77c8a111..3177e7a026cd 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -306,7 +306,18 @@ let
         gcc =
           lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") { abi = "elfv2"; }
           // stdenv.hostPlatform.gcc or { };
-      };
+      }
+      # Preserve MinGW's -mingw32 triple and toolchain.
+      // lib.optionalAttrs stdenv.hostPlatform.isMinGW (
+        removeAttrs stdenv.hostPlatform (
+          lib.systems.functionNames
+          ++ [
+            "isStatic"
+            "hasSharedLibraries"
+            "extensions"
+          ]
+        )
+      );
     };
   };
 
