From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] anders: do not redundantly set strictDeps, use finalAttrs
Date: Mon, 21 Dec 2026 14:41:46 +0000
Message-ID: <605566.patch.e2a7f215a42b@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/e2a7f215a42bd7551c48a7b1cf8dc8cde5b82b75
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144146.IlB-vmaMA9x7wmuRt2POPQ_QuIPux7SyP2Faci92cBg@z>

---
 pkgs/by-name/an/anders/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/anders/package.nix b/pkgs/by-name/an/anders/package.nix
index 8ee83c272cf4..18e06d3d3313 100644
--- a/pkgs/by-name/an/anders/package.nix
+++ b/pkgs/by-name/an/anders/package.nix
@@ -4,7 +4,7 @@
   ocamlPackages,
 }:
 
-ocamlPackages.buildDunePackage rec {
+ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "anders";
   version = "5.0.0";
 
@@ -13,12 +13,10 @@ ocamlPackages.buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "groupoid";
     repo = "anders";
-    tag = version;
+    tag = finalAttrs.version;
     sha256 = "sha256-8T/+faVsmgghjxC4SkXQ5B6KDuhVO9NdwMvu7UDlk/0=";
   };
 
-  strictDeps = true;
-
   nativeBuildInputs = [ ocamlPackages.menhir ];
   buildInputs = [ ocamlPackages.zarith ];
 
@@ -29,4 +27,4 @@ ocamlPackages.buildDunePackage rec {
     license = lib.licenses.isc;
     maintainers = [ ];
   };
-}
+})
