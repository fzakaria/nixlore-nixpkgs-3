From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libdvdcss: check pkg-config files during build
Date: Sun, 13 Dec 2026 03:26:15 +0000
Message-ID: <601658.patch.c189756eed5f@nixpkgs.nixlore.dev>
In-Reply-To: <601658@nixpkgs.nixlore.dev>
References: <601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601658/commits/c189756eed5f421ffb72c3cdff383ff562394d03
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libdvdcss/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index 6081e4ec0060..8afaedab2aad 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -4,7 +4,8 @@
   fetchFromGitLab,
   meson,
   ninja,
-  testers,
+  pkgConfigCheckHook,
+  validatePkgConfig,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,13 +23,16 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
+    validatePkgConfig
   ];
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
   strictDeps = true;
   __structuredAttrs = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "libdvdcss" ];
+
   meta = {
     description = "Library for decrypting DVDs";
     homepage = "https://www.videolan.org/developers/libdvdcss.html";
@@ -41,6 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.unix;
-    pkgConfigModules = [ "libdvdcss" ];
+    inherit (finalAttrs) pkgConfigModules;
   };
 })
