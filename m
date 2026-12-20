From: "Thomas Kyanko" <tkyanko@tkyanko.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove from places it should not have been added
Date: Sun, 20 Dec 2026 04:27:23 +0000
Message-ID: <604936.patch.f140392a1e24@nixpkgs.nixlore.dev>
In-Reply-To: <604936@nixpkgs.nixlore.dev>
References: <604936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604936/commits/f140392a1e24ce6a6def9d64915e673d1a6d349f
X-GitHub-Login: tkyanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-physics/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/jo/jolt-physics/package.nix b/pkgs/by-name/jo/jolt-physics/package.nix
index b8d95e65eb17..fdf10d57e728 100644
--- a/pkgs/by-name/jo/jolt-physics/package.nix
+++ b/pkgs/by-name/jo/jolt-physics/package.nix
@@ -24,14 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeBuildDir = "builddir"; # avoid case-insensitive conflict with ./Build
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Serveral build targets pull in TestFramework, whose shaders need Apple's
+    # Samples and JoltViewer pull in TestFramework, whose shaders need Apple's
     # `metal` compiler on Darwin, which is not available in nixpkgs. These are
     # supported upstream by using the `metal` compiler from an Xcode install.
-      (prev.lib.cmakeBool "TARGET_SAMPLES" false)
-      (prev.lib.cmakeBool "TARGET_VIEWER" false)
-      (prev.lib.cmakeBool "TARGET_UNIT_TESTS" false)
-      (prev.lib.cmakeBool "TARGET_HELLO_WORLD" false)
-      (prev.lib.cmakeBool "TARGET_PERFORMANCE_TEST" false)
+      (lib.cmakeBool "TARGET_SAMPLES" false)
+      (lib.cmakeBool "TARGET_VIEWER" false)
+      (lib.cmakeBool "TARGET_UNIT_TESTS" false)
+      (lib.cmakeBool "TARGET_HELLO_WORLD" false)
+      (lib.cmakeBool "TARGET_PERFORMANCE_TEST" false)
   ];
 
   nativeBuildInputs = [
