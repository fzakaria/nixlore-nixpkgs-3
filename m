From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] radicle-httpd: 0.31.0 -> 0.32.0
Date: Sat, 21 Nov 2026 12:31:36 +0000
Message-ID: <591265.patch.6ba6ce745f48@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/6ba6ce745f48530f7c8463dd92aa660257767e25
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/explorer/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-httpd/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 4469a748aa84..1a62a36545f3 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -2,7 +2,7 @@
   asciidoctor,
   fetchFromRadicle,
   pkg-config,
-  libgit2,
+  libgit2_2,
   zstd,
   git,
   installShellFiles,
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-httpd";
-  version = "0.31.0";
+  version = "0.32.0";
 
   __structuredAttrs = true;
 
@@ -36,10 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "/explorer/Cargo.lock"
     ];
     rootDir = "explorer";
-    hash = "sha256-/H9fhYruAvDtxHm8ShNwGQIhi+cFFpVKwkh41qO+oFk=";
+    hash = "sha256-Z/U7W6cpjjR/ajlGrUaf0zraO2Ed78o11A8M5uC0LoM=";
   };
 
-  cargoHash = "sha256-GDnQzjp4Ov5jvNGiGOO0pdJi2gcPQFlKIcs69xOLgmc=";
+  cargoHash = "sha256-3qwEvMM6afREqZTe4/YISTIw0V9zpnp7GYiU4Mzacco=";
 
   nativeBuildInputs = [
     asciidoctor
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    libgit2
+    libgit2_2
     zstd
   ];
 
@@ -57,6 +57,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = stdenv.hostPlatform.isLinux;
 
+  checkFlags = [ "--skip=children::tests::test_child_in_own_process_group" ];
+
   postInstall = ''
     for page in $(find -name '*.adoc'); do
       asciidoctor -d manpage -b manpage $page
