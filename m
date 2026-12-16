From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vdrsymbols: use finalAttrs
Date: Wed, 16 Dec 2026 23:16:11 +0000
Message-ID: <603447.patch.2092b0cb3fd1@nixpkgs.nixlore.dev>
In-Reply-To: <603447@nixpkgs.nixlore.dev>
References: <603447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603447/commits/2092b0cb3fd15fa17d13d6940ecbb78501183b7a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a
---
 pkgs/by-name/vd/vdrsymbols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vd/vdrsymbols/package.nix b/pkgs/by-name/vd/vdrsymbols/package.nix
index cdbb61d7e37d..fea9e9980ccf 100644
--- a/pkgs/by-name/vd/vdrsymbols/package.nix
+++ b/pkgs/by-name/vd/vdrsymbols/package.nix
@@ -5,12 +5,12 @@
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "vdrsymbols";
   version = "20100612";
 
   src = fetchurl {
-    url = "http://andreas.vdr-developer.org/fonts/download/vdrsymbols-ttf-${version}.tgz";
+    url = "http://andreas.vdr-developer.org/fonts/download/vdrsymbols-ttf-${finalAttrs.version}.tgz";
     hash = "sha256-YxB+JcDkta5are+OQyP/WKDL0vllgn0m26bU9mQ3C/Q=";
   };
 
@@ -31,4 +31,4 @@ stdenvNoCC.mkDerivation rec {
       publicDomain
     ];
   };
-}
+})
