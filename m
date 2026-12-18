From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] nfs-utils: add pkgConfigModules/testMetaPkgConfig
Date: Fri, 18 Dec 2026 23:04:05 +0000
Message-ID: <604439.patch.75483cb2a6b7@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/75483cb2a6b7ce6d4196e914bf459fa363473a83
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 0db1eedb8a23..6e11c839e9ce 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -27,6 +27,7 @@
   libxml2,
   readline,
   udevCheckHook,
+  testers,
   enablePython ? true,
   enableLdap ? true,
   enableSystemd ? true,
@@ -198,6 +199,7 @@ stdenv.mkDerivation (finalAttrs: {
     nfs3-simple = nixosTests.nfs3.simple;
     nfs4-simple = nixosTests.nfs4.simple;
     nfs4-kerberos = nixosTests.nfs4.kerberos;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   passthru.updateScript = ./update.sh;
@@ -218,5 +220,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.dotlambda ];
+    pkgConfigModules = [ "libnfsidmap" ];
   };
 })
