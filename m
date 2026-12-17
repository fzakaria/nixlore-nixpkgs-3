From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] multipath-tools: add hasPkgConfigModules
Date: Thu, 17 Dec 2026 11:55:37 +0000
Message-ID: <603652.patch.62fae11c44e4@nixpkgs.nixlore.dev>
In-Reply-To: <603652@nixpkgs.nixlore.dev>
References: <603652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603652/commits/62fae11c44e4331350b6fc962a0a94595b8ec2a3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multipath-tools/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mu/multipath-tools/package.nix b/pkgs/by-name/mu/multipath-tools/package.nix
index 9ee7bbaeeadb..2a9fff5289fc 100644
--- a/pkgs/by-name/mu/multipath-tools/package.nix
+++ b/pkgs/by-name/mu/multipath-tools/package.nix
@@ -18,6 +18,7 @@
 
   cmocka,
   nixosTests,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -69,6 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
   checkInputs = [ cmocka ];
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    moduleVersions = {
+      libdmmp = "0.2.0";
+    };
+  };
+
   doInstallCheck = true;
 
   meta = {
@@ -76,5 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://christophe.varoqui.free.fr/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libdmmp" ];
   };
 })
