From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beszel: 0.21.2 -> 0.22.0
Date: Tue, 29 Dec 2026 22:47:30 +0000
Message-ID: <609183.patch.305f32928369@nixpkgs.nixlore.dev>
In-Reply-To: <609183@nixpkgs.nixlore.dev>
References: <609183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609183/commits/305f3292836913378a318abd4cd2c3574ee50a1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beszel/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
index c98f5199b8ca..8575c28fc3de 100644
--- a/pkgs/by-name/be/beszel/package.nix
+++ b/pkgs/by-name/be/beszel/package.nix
@@ -9,13 +9,13 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "beszel";
-  version = "0.21.2";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "henrygd";
     repo = "beszel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O5RtDg6V7RBjV7Pe75YppGz8JSVziwfvLBYDD/l6ZAc=";
+    hash = "sha256-R6WqqB3ieoW4rwGnsve6WAoxWmzagAcSjqmPmGUkUmc=";
   };
 
   webui = buildNpmPackage {
@@ -49,12 +49,12 @@ buildGo127Module (finalAttrs: {
 
     sourceRoot = "${finalAttrs.src.name}/internal/site";
 
-    npmDepsHash = "sha256-pL4Qmi17CC4t6G/Mw/AgZUPf6cl0UPm75zfHVfrkoKI=";
+    npmDepsHash = "sha256-qZy72Tu6ObQy4O+kA4MvKfVirVZjV3Tos5DPopegkk8=";
   };
 
   tags = [ "no_self_update" ];
 
-  vendorHash = "sha256-VDFdCoVIB1idUo1Buek6Im4uwYMduYY/PEdSJFgLuFo=";
+  vendorHash = "sha256-OsCkz62U3hxgXSWekjxKSA5RutVpvzFFSuHJ0xHQzuk=";
 
   preBuild = ''
     mkdir -p internal/site/dist
