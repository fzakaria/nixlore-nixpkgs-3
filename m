From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nfs-utils: add pkgConfigModules/testMetaPkgConfig
Date: Fri, 25 Dec 2026 19:25:18 +0000
Message-ID: <607350.patch.a6790659d3ff@nixpkgs.nixlore.dev>
In-Reply-To: <607350@nixpkgs.nixlore.dev>
References: <607350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607350/commits/a6790659d3ffa8ee0ff5d56b05fb92958455a785
X-GitHub-Login: SFrijters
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
