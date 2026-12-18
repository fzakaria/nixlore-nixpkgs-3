From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/92] matrix-authentication-service: 1.31.0 -> 1.31.1
Date: Fri, 18 Dec 2026 20:43:42 +0000
Message-ID: <604396.patch.6d69cd0010e0@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/6d69cd0010e02b64865f09353f9a3a2a2f076e9e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/element-hq/matrix-authentication-service/compare/v1.31.0...v1.31.1

Changelog: https://github.com/element-hq/matrix-authentication-service/releases/tag/v1.31.1
(cherry picked from commit 43a63ad86d31852661f9fb0e38b01451983d11f3)
---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 68923e4d2fd1..4c5a3eab65f1 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -24,18 +24,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-authentication-service";
-  version = "1.31.0";
+  version = "1.31.1";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "matrix-authentication-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GVM50gLyyj9izDaWiS7erxg6O2sv/Qoi8cmInO6Zn0k=";
+    hash = "sha256-wrPw9iSZ7/NwQ+krvL8vNwKs5OrkTyY6WubRgUHDs8g=";
   };
 
   patches = [ ./remove-runtime.patch ];
 
-  cargoHash = "sha256-KRzsor4o6Zt7tdvRU9uT4X5+8Ijy+PSdURh2mENE628=";
+  cargoHash = "sha256-M0idfjG1QSUmYFJfEVDjVQqlMiITkd9JFKosRWeE2Vg=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
