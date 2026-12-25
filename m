From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmng: enable strictDeps, structuredAttrs, add pkgConfigModules and test
Date: Fri, 25 Dec 2026 20:52:29 +0000
Message-ID: <607385.patch.e2e7cfaa77fb@nixpkgs.nixlore.dev>
In-Reply-To: <607385@nixpkgs.nixlore.dev>
References: <607385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607385/commits/e2e7cfaa77fb618202dbc28f7bf106c10b16b559
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmng/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libmng/package.nix b/pkgs/by-name/li/libmng/package.nix
index d643cbf30615..c36bfc308fdd 100644
--- a/pkgs/by-name/li/libmng/package.nix
+++ b/pkgs/by-name/li/libmng/package.nix
@@ -6,6 +6,7 @@
   libpng,
   libjpeg,
   lcms2,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,11 +32,20 @@ stdenv.mkDerivation (finalAttrs: {
     lcms2
   ];
 
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Reference library for reading, displaying, writing and examining Multiple-Image Network Graphics";
     homepage = "https://sourceforge.net/projects/libmng/";
     license = lib.licenses.zlib;
     maintainers = [ ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    pkgConfigModules = [ "libmng" ];
   };
 })
