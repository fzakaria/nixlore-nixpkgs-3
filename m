From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: fix library extensions on static-only platforms
Date: Sun, 20 Dec 2026 03:30:27 +0000
Message-ID: <604924.patch.2a492c935606@nixpkgs.nixlore.dev>
In-Reply-To: <604924@nixpkgs.nixlore.dev>
References: <604924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604924/commits/2a492c935606ac6941b7e0be8e736b57a5b761e0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 lib/systems/default.nix |  6 +++++-
 lib/tests/systems.nix   | 13 +++++++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d8e0fcba1d4a..6fff6101d7af 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -234,7 +234,11 @@ let
             null;
         extensions = {
           staticLibrary = if final.isWindows then ".lib" else ".a";
-          library = if final.isStatic then final.extensions.staticLibrary else final.extensions.sharedLibrary;
+          library =
+            if final.isStatic || !final.hasSharedLibraries then
+              final.extensions.staticLibrary
+            else
+              final.extensions.sharedLibrary;
           executable = if (final.isWindows || final.isCygwin) then ".exe" else "";
 
           ${if final.hasSharedLibraries then "sharedLibrary" else null} =
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 2e3a82890f47..c1f6f2a0a7ba 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -145,6 +145,19 @@ lib.runTests (
         expected = null;
       }
     );
+    test_library_extension_arm_embedded = {
+      expr = (lib.systems.elaborate lib.systems.examples.arm-embedded).extensions.library;
+      expected = ".a";
+    };
+    test_library_extension_static_with_shared_libraries = {
+      expr =
+        (lib.systems.elaborate {
+          system = "x86_64-linux";
+          isStatic = true;
+          hasSharedLibraries = true;
+        }).extensions.library;
+      expected = ".a";
+    };
     test_elaborate_config_over_system = {
       expr =
         (lib.systems.elaborate {
