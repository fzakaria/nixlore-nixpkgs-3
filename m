From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-authentication-service: 1.31.0 -> 1.31.1
Date: Fri, 18 Dec 2026 14:21:23 +0000
Message-ID: <604227.patch.086144b260c0@nixpkgs.nixlore.dev>
In-Reply-To: <604227@nixpkgs.nixlore.dev>
References: <604227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604227/commits/086144b260c0e2ae07428263e1316d1c6907b3ad
X-GitHub-Login: nixpkgs-ci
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
index 01b33f34612e..08a28bdea776 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -22,18 +22,18 @@ let
 in
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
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
