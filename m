From: "Thomas Kyanko" <tkyanko@tkyanko.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add the remaining build targets that fail due to lacking the metal compiler
Date: Sun, 20 Dec 2026 04:27:22 +0000
Message-ID: <604936.patch.bda5aaad684b@nixpkgs.nixlore.dev>
In-Reply-To: <604936@nixpkgs.nixlore.dev>
References: <604936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604936/commits/bda5aaad684bb3bd40456142a5f62ca40db038a2
X-GitHub-Login: tkyanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220042722.5wFxuHCrg8SblsTZgnXL-NZ0p9xWCtYTcbJYR77S_yo@z>

---
 pkgs/by-name/jo/jolt-physics/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/jolt-physics/package.nix b/pkgs/by-name/jo/jolt-physics/package.nix
index 50023b5e0b7d..b8d95e65eb17 100644
--- a/pkgs/by-name/jo/jolt-physics/package.nix
+++ b/pkgs/by-name/jo/jolt-physics/package.nix
@@ -24,11 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeBuildDir = "builddir"; # avoid case-insensitive conflict with ./Build
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Samples and JoltViewer pull in TestFramework, whose shaders need Apple's
+    # Serveral build targets pull in TestFramework, whose shaders need Apple's
     # `metal` compiler on Darwin, which is not available in nixpkgs. These are
     # supported upstream by using the `metal` compiler from an Xcode install.
-    (lib.cmakeBool "TARGET_SAMPLES" false)
-    (lib.cmakeBool "TARGET_VIEWER" false)
+      (prev.lib.cmakeBool "TARGET_SAMPLES" false)
+      (prev.lib.cmakeBool "TARGET_VIEWER" false)
+      (prev.lib.cmakeBool "TARGET_UNIT_TESTS" false)
+      (prev.lib.cmakeBool "TARGET_HELLO_WORLD" false)
+      (prev.lib.cmakeBool "TARGET_PERFORMANCE_TEST" false)
   ];
 
   nativeBuildInputs = [
