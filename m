From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buteo-syncfw: 0.11.12 -> 0.11.13
Date: Sat, 19 Dec 2026 03:02:04 +0000
Message-ID: <604499.patch.22be32faf36c@nixpkgs.nixlore.dev>
In-Reply-To: <604499@nixpkgs.nixlore.dev>
References: <604499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604499/commits/22be32faf36cae29287130ba50f853f05ab47b9e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buteo-syncfw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buteo-syncfw/package.nix b/pkgs/by-name/bu/buteo-syncfw/package.nix
index 68a7c1f4ec8d..2050c2a2e874 100644
--- a/pkgs/by-name/bu/buteo-syncfw/package.nix
+++ b/pkgs/by-name/bu/buteo-syncfw/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "buteo-syncfw";
-  version = "0.11.12";
+  version = "0.11.13";
 
   outputs = [
     "out"
@@ -26,13 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sailfishos";
     repo = "buteo-syncfw";
     tag = finalAttrs.version;
-    hash = "sha256-oalOk4AdW1TEWD6sCiSvYvqsJ1q8fSNM6FlWGlP8H84=";
+    hash = "sha256-cePSk1PA2juVOfFFNr8EbwFSRHt4pq9TBVraIZpkGmI=";
   };
 
   postPatch = ''
     # Wildcard breaks file installation (tries to run ~ "install source/* target/*")
     substituteInPlace doc/doc.pro \
-      --replace-fail 'htmldocs.files = $${PWD}/html/*' 'htmldocs.files = $${PWD}/html' \
       --replace-fail '/usr/share/doc' "$doc/share/doc"
 
     substituteInPlace declarative/declarative.pro \
@@ -110,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       # Version is hardcoded to 1.0.0
+      versionCheck = false;
     };
   };
 
