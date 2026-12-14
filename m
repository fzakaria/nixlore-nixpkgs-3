From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmrss: set passthru.tests.pkg-config
Date: Mon, 14 Dec 2026 23:06:33 +0000
Message-ID: <602545.patch.8b3b5b8ee2da@nixpkgs.nixlore.dev>
In-Reply-To: <602545@nixpkgs.nixlore.dev>
References: <602545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602545/commits/8b3b5b8ee2dafc75523fa0997631ac35aaad1fdc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmrss/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libmrss/package.nix b/pkgs/by-name/li/libmrss/package.nix
index 49daaef8d790..3cfe79a83f02 100644
--- a/pkgs/by-name/li/libmrss/package.nix
+++ b/pkgs/by-name/li/libmrss/package.nix
@@ -6,6 +6,7 @@
   libnxml,
   autoreconfHook,
   pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,11 +34,17 @@ stdenv.mkDerivation (finalAttrs: {
     libnxml
   ];
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     homepage = "https://github.com/bakulf/libmrss";
     description = "C library for parsing, writing and creating RSS/ATOM files or streams";
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ sigmanificient ];
+    pkgConfigModules = [ "mrss" ];
   };
 })
