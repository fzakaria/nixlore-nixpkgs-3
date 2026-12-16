From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] djvulibre: add versionCheckHook/testMetaPkgConfig
Date: Wed, 16 Dec 2026 11:04:57 +0000
Message-ID: <603150.patch.b7b6c8b644a2@nixpkgs.nixlore.dev>
In-Reply-To: <603150@nixpkgs.nixlore.dev>
References: <603150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603150/commits/b7b6c8b644a2be8ac185f55c913dcc05ccf4a8a0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djvulibre/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/dj/djvulibre/package.nix b/pkgs/by-name/dj/djvulibre/package.nix
index ca015cbb497b..20a500955528 100644
--- a/pkgs/by-name/dj/djvulibre/package.nix
+++ b/pkgs/by-name/dj/djvulibre/package.nix
@@ -8,6 +8,8 @@
   librsvg,
   libiconv,
   bash,
+  versionCheckHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,6 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "bin"}/bin/djvumake";
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -58,5 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ Anton-Latukha ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "ddjvuapi" ];
   };
 })
