From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] element-call: 0.29.0 -> 0.30.2
Date: Tue, 22 Dec 2026 20:49:50 +0000
Message-ID: <606133.patch.328e80d4532f@nixpkgs.nixlore.dev>
In-Reply-To: <606133@nixpkgs.nixlore.dev>
References: <606133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606133/commits/328e80d4532f43778f6ea28d33f5c7914553cf19
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/element-hq/element-call/releases/tag/v0.30.0
Changelog: https://github.com/element-hq/element-call/releases/tag/v0.30.1
Changelog: https://github.com/element-hq/element-call/releases/tag/v0.30.2
Diff: https://github.com/element-hq/element-call/compare/v0.29.0...v0.30.2
(cherry picked from commit 0e670791b7a33f99963b4d0e9c2f6ec5ddd6bcbd)
---
 pkgs/by-name/el/element-call/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 31a1ed0bbc37..57a2022cfbb2 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -16,20 +16,20 @@ let
   # Keep this in sync with upstream locked version (likely a stable release, but not always latest)
   matrix-js-sdk = stdenv.mkDerivation (finalAttrs: {
     pname = "matrix-js-sdk";
-    version = "45.2.0";
+    version = "45.4.0";
 
     src = fetchFromGitHub {
       owner = "matrix-org";
       repo = "matrix-js-sdk";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-xnUMEgnm+8Z5/bBCR/jXJ5J7sTbqJhm+OMCohN17+sk=";
+      hash = "sha256-jShiMWL6qih6XjqtmACkkFU78QSsPTQmxAglNDDw+kY=";
     };
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 5;
-      hash = "sha256-pYdxVbNemr+hiNhvCwxagFUjnJnddrO9R4p0fCMBvEM=";
+      hash = "sha256-WUgjTods+RDFyV1yW/bMXCHKcXbirFlGREWJW3r6HqQ=";
     };
 
     nativeBuildInputs = [
@@ -58,20 +58,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-call";
-  version = "0.29.0";
+  version = "0.30.2";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-call";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KSc9N36Jm50ac0sRyjBa2fg31dutSV7AnG4YobyBeZc=";
+    hash = "sha256-hjfX6RTNar2gBJaPmPj3eWJ0c1fiVslnW9X58M14WWI=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-nPv/cxhAyRRNlkxvDQn1w/LmSzWTBjhGZUcD2A2K64g=";
+    hash = "sha256-tvNnX+IlVWYsSMEQ9v+hetaQ0BtyjgP2fPT4bp3BJsA=";
   };
 
   inherit matrix-js-sdk;
