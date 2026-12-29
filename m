From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yara: add pkgConfigModules and test
Date: Tue, 29 Dec 2026 13:38:38 +0000
Message-ID: <608931.patch.71faf6ecae51@nixpkgs.nixlore.dev>
In-Reply-To: <608931@nixpkgs.nixlore.dev>
References: <608931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608931/commits/71faf6ecae51e2383e9f7c035fd5ba432c0eb92c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ya/yara/package.nix b/pkgs/by-name/ya/yara/package.nix
index fbd769718d82..53f3d22ae16a 100644
--- a/pkgs/by-name/ya/yara/package.nix
+++ b/pkgs/by-name/ya/yara/package.nix
@@ -15,6 +15,7 @@
   enableMagic ? true,
   file,
   enableStatic ? false,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/bin/yara
   '';
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -71,5 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "yara";
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "yara" ];
   };
 })
