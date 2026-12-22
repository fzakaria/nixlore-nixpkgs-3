From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] curie: use finalAttrs
Date: Tue, 22 Dec 2026 18:53:13 +0000
Message-ID: <606062.patch.682ab5f50597@nixpkgs.nixlore.dev>
In-Reply-To: <606062@nixpkgs.nixlore.dev>
References: <606062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606062/commits/682ab5f50597b42da9c8369bdef41e3d6a133c34
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/curie/package.nix b/pkgs/by-name/cu/curie/package.nix
index 94242cd48555..262f6b6cb773 100644
--- a/pkgs/by-name/cu/curie/package.nix
+++ b/pkgs/by-name/cu/curie/package.nix
@@ -5,12 +5,12 @@
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "curie";
   version = "1.0";
 
   src = fetchurl {
-    url = "https://github.com/oppiliappan/curie/releases/download/v${version}/curie-v${version}.tar.gz";
+    url = "https://github.com/oppiliappan/curie/releases/download/v${finalAttrs.version}/curie-v${finalAttrs.version}.tar.gz";
     hash = "sha256-B89GNbOmm3lY/cRWQJEFu/5morCM/WrRQb/m6covbt8=";
   };
 
@@ -25,4 +25,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ moni ];
   };
-}
+})
