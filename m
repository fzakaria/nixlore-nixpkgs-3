From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] element-call: 0.28.2 -> 0.29.0
Date: Thu, 24 Dec 2026 09:41:34 +0000
Message-ID: <606832.patch.f2590bd425b6@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/f2590bd425b6ac72d221da308527bd46e8b64e4e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094134.i3qxbYz9Q_xBNyd2ps2BK0RiwZXWSYvVkfZKJwwXUqY@z>

Changelog: https://github.com/element-hq/element-call/releases/tag/v0.29.0
Diff: https://github.com/element-hq/element-call/compare/v0.28.2...v0.29.0
(cherry picked from commit 81d31df8cdc3b2a5b2c0774e234bd4e1743b749d)
---
 pkgs/by-name/el/element-call/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index caca435d56da..31a1ed0bbc37 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -16,20 +16,20 @@ let
   # Keep this in sync with upstream locked version (likely a stable release, but not always latest)
   matrix-js-sdk = stdenv.mkDerivation (finalAttrs: {
     pname = "matrix-js-sdk";
-    version = "44.0.0-unstable-2026-10-14";
+    version = "45.2.0";
 
     src = fetchFromGitHub {
       owner = "matrix-org";
       repo = "matrix-js-sdk";
-      rev = "3f05dc4d104a3dfc753c5e3549a18c74fab4b076";
-      hash = "sha256-r2NcIeG+/6mQUXWWiMBZya6XiBfzu5RaXvkCy8mh/8U=";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-xnUMEgnm+8Z5/bBCR/jXJ5J7sTbqJhm+OMCohN17+sk=";
     };
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 5;
-      hash = "sha256-1KyZI4Eif4fLtkMkf67dj/qavMIUMRXMz3GACn99I3g=";
+      hash = "sha256-pYdxVbNemr+hiNhvCwxagFUjnJnddrO9R4p0fCMBvEM=";
     };
 
     nativeBuildInputs = [
@@ -58,20 +58,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-call";
-  version = "0.28.2";
+  version = "0.29.0";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-call";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jK2THcjZa+9sKD1PNruUO5pCyn72LkwSLnrFOHqbEMg=";
+    hash = "sha256-KSc9N36Jm50ac0sRyjBa2fg31dutSV7AnG4YobyBeZc=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-AGsaLrtGxr23fLsRwKIPf90R5oZDx6Y0EiJOo02R8Ls=";
+    hash = "sha256-nPv/cxhAyRRNlkxvDQn1w/LmSzWTBjhGZUcD2A2K64g=";
   };
 
   inherit matrix-js-sdk;
