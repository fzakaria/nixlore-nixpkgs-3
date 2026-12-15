From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multipath-tools: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Tue, 15 Dec 2026 13:59:30 +0000
Message-ID: <602783.patch.0fd15e82b04d@nixpkgs.nixlore.dev>
In-Reply-To: <602783@nixpkgs.nixlore.dev>
References: <602783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602783/commits/0fd15e82b04d151ca8e7466fa5a67d46d307a54d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multipath-tools/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mu/multipath-tools/package.nix b/pkgs/by-name/mu/multipath-tools/package.nix
index 9ee7bbaeeadb..50291c9f624d 100644
--- a/pkgs/by-name/mu/multipath-tools/package.nix
+++ b/pkgs/by-name/mu/multipath-tools/package.nix
@@ -18,6 +18,7 @@
 
   cmocka,
   nixosTests,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -71,10 +72,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    # 'libdmmp' is a separate sub-package with a different version
+    versionCheck = false;
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Tools for the Linux multipathing storage driver";
     homepage = "http://christophe.varoqui.free.fr/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libdmmp" ];
   };
 })
