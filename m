From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sccache: fix static build
Date: Thu, 17 Dec 2026 11:48:46 +0000
Message-ID: <603649.patch.b2052fed5ba2@nixpkgs.nixlore.dev>
In-Reply-To: <603649@nixpkgs.nixlore.dev>
References: <603649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603649/commits/b2052fed5ba247b88bec2198390685eb4e75f5e4
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccache/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 58dd38cb9150..6464f9dd82c5 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   fetchpatch,
   rustPlatform,
@@ -71,6 +72,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cacert
   ];
 
+  checkFlags = [
+    "--exact"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isStatic [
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
 
