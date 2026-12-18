From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscap: switch libgcrypt to nss
Date: Fri, 18 Dec 2026 15:47:01 +0000
Message-ID: <604263.patch.a5db7e566e2f@nixpkgs.nixlore.dev>
In-Reply-To: <604263@nixpkgs.nixlore.dev>
References: <604263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604263/commits/a5db7e566e2f0a40e582162925efa3b2d6ee4d25
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscap/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index 71ddd49870d0..5827e4795335 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -15,7 +15,7 @@
   glib,
   python3,
   swig,
-  libgcrypt,
+  nss,
   opendbx,
   xmlbird,
   haskellPackages,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
       bzip2
       yaml-filter
       python3
-      libgcrypt
+      nss
       libxml2
       systemdLibs
       haskellPackages.pthread
@@ -135,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_TESTING=ON"
     "-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON"
     "-DCMAKE_POLICY_DEFAULT_CMP0025=NEW"
+    "-DWITH_CRYPTO=nss"
   ];
 
   postBuild = ''
