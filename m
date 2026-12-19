From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] cryptomator: remove stale version environment variables
Date: Sat, 19 Dec 2026 17:10:40 +0000
Message-ID: <604730.patch.f77131d40fcd@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/f77131d40fcd3282b21fc0d0f62bff9ac0083e4e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build output is unchanged, version is passed with java flags and it's
visible in the GUI.

(cherry picked from commit 596a1f47e6145efdbf28b463f62a7c2b2f1c9444)
---
 pkgs/by-name/cr/cryptomator/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 78184d589c70..c34bb727cb56 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -46,11 +46,6 @@ maven.buildMavenPackage (finalAttrs: {
     freetype
   ];
 
-  preBuild = ''
-    VERSION=${finalAttrs.version}
-    SEMVER_STR=${finalAttrs.version}
-  '';
-
   # This is based on the instructins in https://github.com/cryptomator/cryptomator/blob/develop/dist/linux/appimage/build.sh
   installPhase = ''
     runHook preInstall
