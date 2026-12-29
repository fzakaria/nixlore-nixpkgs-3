From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kochi-substitute: use installFonts, finalAttrs
Date: Tue, 29 Dec 2026 22:50:27 +0000
Message-ID: <609185.patch.bc570e3c3e45@nixpkgs.nixlore.dev>
In-Reply-To: <609185@nixpkgs.nixlore.dev>
References: <609185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609185/commits/bc570e3c3e453c0e7b7dec5a3bafd2048e7a74be
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kochi-substitute/package.nix | 27 ++++++++------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ko/kochi-substitute/package.nix b/pkgs/by-name/ko/kochi-substitute/package.nix
index 198e6e4f10d9..2eee05042061 100644
--- a/pkgs/by-name/ko/kochi-substitute/package.nix
+++ b/pkgs/by-name/ko/kochi-substitute/package.nix
@@ -1,40 +1,35 @@
 {
+  installFonts,
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   dpkg,
 }:
 
-let
-  version = "20030809";
-in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kochi-substitute";
-  inherit version;
+  version = "20030809";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-gothic_${version}-15_all.deb";
+    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-gothic_${finalAttrs.version}-15_all.deb";
     sha256 = "6e2311cd8e880a9328e4d3eef34a1c1f024fc87fba0dce177a0e1584a7360fea";
   };
 
   src2 = fetchurl {
-    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-mincho_${version}-15_all.deb";
+    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-mincho_${finalAttrs.version}-15_all.deb";
     sha256 = "91ce6c993a3a0f77ed85db76f62ce18632b4c0cbd8f864676359a17ae5e6fa3c";
   };
 
-  nativeBuildInputs = [ dpkg ];
+  nativeBuildInputs = [
+    installFonts
+    dpkg
+  ];
 
   unpackCmd = ''
     dpkg-deb --fsys-tarfile $src | tar xf - ./usr/share/fonts/truetype/kochi/kochi-gothic-subst.ttf
     dpkg-deb --fsys-tarfile $src2 | tar xf - ./usr/share/fonts/truetype/kochi/kochi-mincho-subst.ttf
   '';
 
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp ./share/fonts/truetype/kochi/kochi-gothic-subst.ttf $out/share/fonts/truetype/
-    cp ./share/fonts/truetype/kochi/kochi-mincho-subst.ttf $out/share/fonts/truetype/
-  '';
-
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
   outputHash = "10hcrf51npc1w2jsz5aiw07dgw96vs4wmsz4ai9zyaswipvf8ddy";
@@ -50,4 +45,4 @@ stdenv.mkDerivation {
     license = lib.licenses.wadalab;
     maintainers = [ ];
   };
-}
+})
