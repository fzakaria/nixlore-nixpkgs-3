From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kochi-substitute: use SRI hashes
Date: Tue, 29 Dec 2026 22:50:29 +0000
Message-ID: <609185.patch.f9a0cf52316a@nixpkgs.nixlore.dev>
In-Reply-To: <609185@nixpkgs.nixlore.dev>
References: <609185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609185/commits/f9a0cf52316a51d3cfaa0f90b9d356c2fa8055cb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kochi-substitute/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kochi-substitute/package.nix b/pkgs/by-name/ko/kochi-substitute/package.nix
index 0c3f0dfb4bcb..4c1f30f15d59 100644
--- a/pkgs/by-name/ko/kochi-substitute/package.nix
+++ b/pkgs/by-name/ko/kochi-substitute/package.nix
@@ -15,12 +15,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-gothic_${finalAttrs.version}-15_all.deb";
-    sha256 = "6e2311cd8e880a9328e4d3eef34a1c1f024fc87fba0dce177a0e1584a7360fea";
+    hash = "sha256-biMRzY6ICpMo5NPu80ocHwJPyH+6Dc4Xeg4VhKc2D+o=";
   };
 
   src2 = fetchurl {
     url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-mincho_${finalAttrs.version}-15_all.deb";
-    sha256 = "91ce6c993a3a0f77ed85db76f62ce18632b4c0cbd8f864676359a17ae5e6fa3c";
+    sha256 = "sha256-kc5smTo6D3fthdt29izhhjK0wMvY+GRnY1mheuXm+jw=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +35,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = "10hcrf51npc1w2jsz5aiw07dgw96vs4wmsz4ai9zyaswipvf8ddy";
+  outputHash = "sha256-vjXk9o1cK/9TVOTryoneJvHXDuBRla+l4IFdG4rLDII=";
 
   meta = {
     description = "Japanese font, a free replacement for MS Gothic and MS Mincho";
