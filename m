From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] lixPackageSets.*.lix: require cargoDeps in all cases
Date: Tue, 15 Dec 2026 22:23:40 +0000
Message-ID: <602979.patch.85da7c0ce5fc@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/85da7c0ce5fc7e6f1286586106fe47dc7a1a4591
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222340.rf6MtpJiT7m8oIxMFibd-nrvZQhPPjlC68psPT0oYSY@z>

---
 pkgs/tools/package-management/lix/common-lix.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 99b9d3ff90f8..ed1cbe2540cc 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -3,7 +3,7 @@
   suffix ? "",
   version,
   src,
-  cargoDeps ? null,
+  cargoDeps,
   patches ? [ ],
   knownVulnerabilities ? [ ],
   updateScript ? null,
@@ -11,9 +11,6 @@
   useLicxxbridge ? false,
 }@args:
 
-assert lib.assertMsg (
-  lib.versionAtLeast version "2.92" -> cargoDeps != null
-) "`cargoDeps` must be set for Lix ≥ 2.92";
 assert lib.assertMsg (
   lib.versionOlder version "2.96" -> !useMimalloc
 ) "`useMimalloc` is only supported on Lix >= 2.96";
@@ -304,11 +301,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Meson allows referencing a /usr/share/cargo/registry shaped thing for subproject sources.
     # Turns out the Nix-generated Cargo dependencies are named the same as they
     # would be in a Cargo registry cache.
-    MESON_PACKAGE_CACHE_DIR =
-      if finalAttrs.cargoDeps != null then
-        "${finalAttrs.cargoDeps}/source-registry-0"
-      else
-        "lix: no `MESON_PACKAGE_CACHE_DIR`, set `cargoDeps`";
+    MESON_PACKAGE_CACHE_DIR = "${finalAttrs.cargoDeps}/source-registry-0";
 
     # Defense-in-depth: never inherit an executable stack from a dependency.
     # It does happen: https://github.com/NixOS/nixpkgs/issues/567777.
