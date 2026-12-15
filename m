From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbc: enable strictDeps, structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Tue, 15 Dec 2026 23:21:20 +0000
Message-ID: <602992.patch.8ecf03ae7cc6@nixpkgs.nixlore.dev>
In-Reply-To: <602992@nixpkgs.nixlore.dev>
References: <602992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602992/commits/8ecf03ae7cc6aa276c02f214f5ac4c90c0c5ce1e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbc/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sb/sbc/package.nix b/pkgs/by-name/sb/sbc/package.nix
index f68b63a270cd..d863cb690e4c 100644
--- a/pkgs/by-name/sb/sbc/package.nix
+++ b/pkgs/by-name/sb/sbc/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   libsndfile,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,11 +24,18 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libsndfile ];
 
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "SubBand Codec Library";
     homepage = "https://bluez.github.io/";
     changelog = "https://git.kernel.org/pub/scm/bluetooth/sbc.git/tree/ChangeLog?h=${finalAttrs.version}";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "sbc" ];
   };
 })
