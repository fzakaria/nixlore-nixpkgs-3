From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo: make patchable
Date: Fri, 18 Dec 2026 13:57:45 +0000
Message-ID: <604220.patch.b1de38a41760@nixpkgs.nixlore.dev>
In-Reply-To: <604220@nixpkgs.nixlore.dev>
References: <604220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604220/commits/b1de38a417609a3896e33876f3cf5fd45bd47537
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi agent, deepseek-v4.1-flash-1214
---
 pkgs/by-name/fo/forgejo/generic.nix | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index a18a36eb63b8..cc474283a7ca 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -9,6 +9,7 @@
 }:
 
 {
+  applyPatches,
   bash,
   brotli,
   buildGoModule,
@@ -22,6 +23,9 @@
   nixosTests,
   openssh,
   sqliteSupport ? true,
+  extraPatches ? [ ],
+  overrideNpmDepsHash ? null,
+  overrideVendorHash ? null,
   lndir,
   runCommand,
   stdenv,
@@ -32,15 +36,29 @@
 }:
 
 let
-  src = fetchFromCodeberg {
+  fetchedSrc = fetchFromCodeberg {
     owner = "forgejo";
     repo = "forgejo";
     inherit rev hash;
   };
 
+  src =
+    if extraPatches == [ ] then
+      fetchedSrc
+    else
+      applyPatches {
+        name = "forgejo-${version}-source";
+        src = fetchedSrc;
+        patches = extraPatches;
+      };
+
+  npmDepsHash' = if overrideNpmDepsHash != null then overrideNpmDepsHash else npmDepsHash;
+  vendorHash' = if overrideVendorHash != null then overrideVendorHash else vendorHash;
+
   frontend = buildNpmPackage {
     pname = "forgejo-frontend";
-    inherit src version npmDepsHash;
+    inherit src version;
+    npmDepsHash = npmDepsHash';
 
     buildPhase = ''
       ./node_modules/.bin/webpack
@@ -59,9 +77,10 @@ buildGoModule rec {
   inherit
     version
     src
-    vendorHash
     ;
 
+  vendorHash = vendorHash';
+
   subPackages = [
     "."
     "contrib/environment-to-ini"
@@ -199,6 +218,9 @@ buildGoModule rec {
     # allow nix-update to handle npmDepsHash
     inherit (frontend) npmDeps;
 
+    # expose the current patch list so overlays can append to it
+    inherit extraPatches;
+
     data-compressed =
       runCommand "forgejo-data-compressed"
         {
