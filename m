From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] raygui: set passthru.tests.pkg-config
Date: Mon, 14 Dec 2026 23:20:34 +0000
Message-ID: <602554.patch.57b1a54197cf@nixpkgs.nixlore.dev>
In-Reply-To: <602554@nixpkgs.nixlore.dev>
References: <602554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602554/commits/57b1a54197cfbaa8b06907719ff50a4de742c27c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raygui/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ra/raygui/package.nix b/pkgs/by-name/ra/raygui/package.nix
index b1d747aa53cd..b5886fd75931 100644
--- a/pkgs/by-name/ra/raygui/package.nix
+++ b/pkgs/by-name/ra/raygui/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   lib,
+  testers,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -37,11 +38,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+   passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     description = "Simple and easy-to-use immediate-mode gui library";
     homepage = "https://github.com/raysan5/raygui";
     license = lib.licenses.zlib;
     maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "raygui" ];
   };
 })
