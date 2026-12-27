From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] libmng: enable strictDeps, structuredAttrs, add pkgConfigModules and test
Date: Sun, 27 Dec 2026 04:25:58 +0000
Message-ID: <607904.patch.e2e7cfaa77fb@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/e2e7cfaa77fb618202dbc28f7bf106c10b16b559
X-GitHub-Login: vpayno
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
