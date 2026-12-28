From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocsp-server: remove unused mbedtls
Date: Mon, 28 Dec 2026 14:26:51 +0000
Message-ID: <608514.patch.a823a0f0f6e9@nixpkgs.nixlore.dev>
In-Reply-To: <608514@nixpkgs.nixlore.dev>
References: <608514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608514/commits/a823a0f0f6e997f2d8f50027661d47d818a52a54
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocsp-server/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocsp-server/package.nix b/pkgs/by-name/oc/ocsp-server/package.nix
index 5d648be6b44f..e2e805124e18 100644
--- a/pkgs/by-name/oc/ocsp-server/package.nix
+++ b/pkgs/by-name/oc/ocsp-server/package.nix
@@ -9,7 +9,6 @@
   sqlite,
   mariadb,
   postgresql,
-  mbedtls,
   versionCheckHook,
   nix-update-script,
 }:
@@ -45,7 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
     mariadb
     postgresql
-    mbedtls
   ];
 
   nativeInstallCheckInputs = [
