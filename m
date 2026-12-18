From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ttf-indic: set __structuredAttrs, strictDeps
Date: Fri, 18 Dec 2026 22:57:54 +0000
Message-ID: <604438.patch.5e8ecc6fc9c5@nixpkgs.nixlore.dev>
In-Reply-To: <604438@nixpkgs.nixlore.dev>
References: <604438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604438/commits/5e8ecc6fc9c5e0efea9f0afe516e277b031b11be
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-indic/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tt/ttf-indic/package.nix b/pkgs/by-name/tt/ttf-indic/package.nix
index b0c282b3eac9..1980aab6d841 100644
--- a/pkgs/by-name/tt/ttf-indic/package.nix
+++ b/pkgs/by-name/tt/ttf-indic/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation (finalAttrs:{
   pname = "ttf-indic";
   version = "0.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://laban.lysator.liu.se/pub/void-ppc-sources/indic-otf-${finalAttrs.version}/indic-otf-${finalAttrs.version}.tar.gz";
     hash = "sha256-ZFmg1JanAf3eeF7M+yohrXYSUb0zLgNSFldEMzkhXnI=";
