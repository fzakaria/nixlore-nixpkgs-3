From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/54] libxml2: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:50 +0000
Message-ID: <607221.patch.bee56efac6fa@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/bee56efac6fa81a34cafb20643dba432aa8a7d92
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134450.sMHbpHq2O_RYADjy6RLuHPnKDEfFlzH-0cU22PJw-Kk@z>

---
 pkgs/development/libraries/libxml2/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 072f644112f3..94b8a1a53c50 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -151,7 +151,6 @@ stdenv'.mkDerivation (finalAttrs: {
         package = finalAttrs.finalPackage;
       };
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "LibXml2" ];
         package = finalAttrs.finalPackage;
       };
     };
@@ -165,6 +164,7 @@ stdenv'.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     pkgConfigModules = [ "libxml-2.0" ];
+    cmakeConfigModules = [ "LibXml2" ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "xmlsoft" finalAttrs.version;
     # Python limits cross-compilation to an allowlist of host OSes.
     # https://github.com/python/cpython/blob/dfad678d7024ab86d265d84ed45999e031a03691/configure.ac#L534-L562
