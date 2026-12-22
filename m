From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/71] ocamlPackages.hmap: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:25 +0000
Message-ID: <605990.patch.f964131450fe@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/f964131450fea348ff78b4a6c85eb0835ef6b014
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140425.FTvJzFor7m-FED_m_yjQPjEzVzeRwkP2a0FPJGhaJEI@z>

---
 pkgs/development/ocaml-modules/hmap/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/hmap/default.nix b/pkgs/development/ocaml-modules/hmap/default.nix
index 68d2d522caa8..898201b18fb2 100644
--- a/pkgs/development/ocaml-modules/hmap/default.nix
+++ b/pkgs/development/ocaml-modules/hmap/default.nix
@@ -11,13 +11,13 @@
 let
   minimumSupportedOcamlVersion = "4.02.0";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hmap";
   version = "0.8.1";
-  name = "ocaml${ocaml.version}-${pname}-${version}";
+  name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
 
   src = fetchurl {
-    url = "https://erratique.ch/software/hmap/releases/${pname}-${version}.tbz";
+    url = "https://erratique.ch/software/hmap/releases/hmap-${finalAttrs.version}.tbz";
     hash = "sha256-agDbGxK29V4bJBnyBv37qmaeFLUcePisPP+gpYiXvoM=";
   };
 
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
 
   checkPhase = "${topkg.run} test";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Heterogeneous value maps for OCaml";
     homepage = "https://erratique.ch/software/hmap";
@@ -46,4 +48,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.pmahoney ];
     broken = !(lib.versionOlder minimumSupportedOcamlVersion ocaml.version);
   };
-}
+})
