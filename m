From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sccache: fix static build
Date: Thu, 17 Dec 2026 11:48:46 +0000
Message-ID: <603649.patch.850838c379c2@nixpkgs.nixlore.dev>
In-Reply-To: <603649@nixpkgs.nixlore.dev>
References: <603649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603649/commits/850838c379c2a0b53310ff7588aa644499e1dc8d
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccache/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 58dd38cb9150..3bc527f94dae 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   fetchpatch,
   rustPlatform,
@@ -71,6 +72,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cacert
   ];
 
+  checkFlags = [
+    "--exact"
+  ] ++ lib.optionals stdenv.hostPlatform.isStatic [
+    # ldd failed on a non-ET_EXEC elf
+    "--skip=compiler::rust::test_toolchain_package_through_symlinked_libdir"
+  ];
+
+  cargoTestFlags = [
+    "--no-fail-fast"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
