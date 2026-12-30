From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iscc: 6.4.1 -> 7.1.1
Date: Wed, 30 Dec 2026 23:09:23 +0000
Message-ID: <609604.patch.d21880729a36@nixpkgs.nixlore.dev>
In-Reply-To: <609604@nixpkgs.nixlore.dev>
References: <609604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609604/commits/d21880729a363fa1cdbdec873b67a91bc3549077
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jrsoftware/issrc/compare/is-6_4_1...is-7_1_1
Changelog: https://jrsoftware.org/files/is7-whatsnew.htm

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/is/iscc/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
index 53f8a898824e..5f7d3b8eb17b 100644
--- a/pkgs/by-name/is/iscc/package.nix
+++ b/pkgs/by-name/is/iscc/package.nix
@@ -7,12 +7,13 @@
   nix-update-script,
   runCommand,
   stdenvNoCC,
+  versionCheckHook,
   wineWow64Packages,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "iscc";
-  version = "6.4.1";
+  version = "7.1.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,8 +21,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchurl {
     url = "https://github.com/jrsoftware/issrc/releases/download/is-${
       lib.replaceString "." "_" finalAttrs.version
-    }/innosetup-${finalAttrs.version}.exe";
-    hash = "sha256-9Bdg4fGuFdIIm7arFi4hcguSrnUG7XBmezkgAGPWjjQ=";
+    }/innosetup-${finalAttrs.version}-x64.exe";
+    hash = "sha256-ilpnEcN2am5ft08oC6DjVR5xnOlFONkB/b0fj5kgs/A=";
   };
 
   nativeBuildInputs = [ innoextract ];
@@ -46,6 +47,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   dontBuild = true;
   dontConfigure = true;
 
