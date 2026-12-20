From: "Thomas Kyanko" <tkyanko@tkyanko.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jolt-physics: Add apple-sdk-15 as build input and ignore optional targets that require the metal compiler
Date: Sun, 20 Dec 2026 04:27:21 +0000
Message-ID: <604936.patch.09889cb61870@nixpkgs.nixlore.dev>
In-Reply-To: <604936@nixpkgs.nixlore.dev>
References: <604936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604936/commits/09889cb61870c69cce54ebe7b6b6bbbf0e253804
X-GitHub-Login: tkyanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-physics/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/jo/jolt-physics/package.nix b/pkgs/by-name/jo/jolt-physics/package.nix
index ccaa6e420a84..fdf10d57e728 100644
--- a/pkgs/by-name/jo/jolt-physics/package.nix
+++ b/pkgs/by-name/jo/jolt-physics/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  apple-sdk_15,
   cmake,
   fetchFromGitHub,
   nix-update-script,
@@ -22,10 +23,27 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeDir = "../Build";
   cmakeBuildDir = "builddir"; # avoid case-insensitive conflict with ./Build
 
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Samples and JoltViewer pull in TestFramework, whose shaders need Apple's
+    # `metal` compiler on Darwin, which is not available in nixpkgs. These are
+    # supported upstream by using the `metal` compiler from an Xcode install.
+      (lib.cmakeBool "TARGET_SAMPLES" false)
+      (lib.cmakeBool "TARGET_VIEWER" false)
+      (lib.cmakeBool "TARGET_UNIT_TESTS" false)
+      (lib.cmakeBool "TARGET_HELLO_WORLD" false)
+      (lib.cmakeBool "TARGET_PERFORMANCE_TEST" false)
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    # JoltPhysics builds with `metal` shader support on Darwin and uses features
+    # from SDK 15 that are not supported by older SDK versions.
+    apple-sdk_15
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
