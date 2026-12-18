From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscap: 1.4.2 -> 1.4.6, unbreak, switch libgcrypt to nss
Date: Fri, 18 Dec 2026 15:47:01 +0000
Message-ID: <604263.patch.e6b12cc18d58@nixpkgs.nixlore.dev>
In-Reply-To: <604263@nixpkgs.nixlore.dev>
References: <604263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604263/commits/e6b12cc18d580bbd37a18f54edf0a6f566dc464b
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscap/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index 71ddd49870d0..87a9d4c1c716 100644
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
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openscap";
-  version = "1.4.2";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "OpenSCAP";
     repo = "openscap";
     rev = finalAttrs.version;
-    hash = "sha256-AOldgYS8qMOLB/Nm2/O0obdDOrefSrubTETb50f3Gv8=";
+    hash = "sha256-8v3psAw5QygW6gr/C+ksYJkfXK39q7Yc8mM6uJqoviM=";
   };
 
   strictDeps = true;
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
