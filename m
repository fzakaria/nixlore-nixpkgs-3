From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] element-call: 0.28.0 -> 0.28.2
Date: Tue, 22 Dec 2026 20:49:48 +0000
Message-ID: <606133.patch.870406603a4b@nixpkgs.nixlore.dev>
In-Reply-To: <606133@nixpkgs.nixlore.dev>
References: <606133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606133/commits/870406603a4ba6d2d06e4ee72b42b5f85c81fac2
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/element-hq/element-call/releases/tag/v0.28.1
Changelog: https://github.com/element-hq/element-call/releases/tag/v0.28.2
Diff: https://github.com/element-hq/element-call/compare/v0.28.0...v0.28.2
(cherry picked from commit cb238437b0eb4a76b7c974a1fbf42366398dd920)
---
 pkgs/by-name/el/element-call/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 53d39720ae1d..caca435d56da 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -16,20 +16,20 @@ let
   # Keep this in sync with upstream locked version (likely a stable release, but not always latest)
   matrix-js-sdk = stdenv.mkDerivation (finalAttrs: {
     pname = "matrix-js-sdk";
-    version = "43.0.0-unstable-2026-10-01";
+    version = "44.0.0-unstable-2026-10-14";
 
     src = fetchFromGitHub {
       owner = "matrix-org";
       repo = "matrix-js-sdk";
-      rev = "fa4772a4ddd335a5a8bfbf8bb21df49b70f7a999";
-      hash = "sha256-ldquetRKrjgI+YN2zp6mXzqEqSpBFqKCwJw8UEoD+gY=";
+      rev = "3f05dc4d104a3dfc753c5e3549a18c74fab4b076";
+      hash = "sha256-r2NcIeG+/6mQUXWWiMBZya6XiBfzu5RaXvkCy8mh/8U=";
     };
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
-      fetcherVersion = 4;
-      hash = "sha256-TPr/z7D9FkvToUE1gQEZwXMMllx5U224s8+O9yNT2BM=";
+      fetcherVersion = 5;
+      hash = "sha256-1KyZI4Eif4fLtkMkf67dj/qavMIUMRXMz3GACn99I3g=";
     };
 
     nativeBuildInputs = [
@@ -58,20 +58,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-call";
-  version = "0.28.0";
+  version = "0.28.2";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-call";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c/Q1xUGYU0odkDsRcEnPJPIo3pWbx/dMcpPBhGF07OQ=";
+    hash = "sha256-jK2THcjZa+9sKD1PNruUO5pCyn72LkwSLnrFOHqbEMg=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-0PLGOvevYMXvRWmC3ic0+oABuNU3jMGGn2ABHftsnOM=";
+    fetcherVersion = 5;
+    hash = "sha256-AGsaLrtGxr23fLsRwKIPf90R5oZDx6Y0EiJOo02R8Ls=";
   };
 
   inherit matrix-js-sdk;
