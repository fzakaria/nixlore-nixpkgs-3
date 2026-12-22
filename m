From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/71] ocamlPackages.hacl-star-raw: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:24 +0000
Message-ID: <605990.patch.b81ddcc63bd2@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/b81ddcc63bd27e3bf0564d659ad2cb4f77cec58d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140424.GRLl_yHpsVDq6Pq2BniUjT1Mgjill_DrsHHoyry9eXY@z>

---
 pkgs/development/ocaml-modules/hacl-star/raw.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
index 5bbfec668c33..4e34ca13d1f0 100644
--- a/pkgs/development/ocaml-modules/hacl-star/raw.nix
+++ b/pkgs/development/ocaml-modules/hacl-star/raw.nix
@@ -9,12 +9,12 @@
   ctypes,
   cppo,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-hacl-star-raw";
   version = "0.7.2";
 
   src = fetchzip {
-    url = "https://github.com/cryspen/hacl-packages/releases/download/ocaml-v${version}/hacl-star.${version}.tar.gz";
+    url = "https://github.com/cryspen/hacl-packages/releases/download/ocaml-v${finalAttrs.version}/hacl-star.${finalAttrs.version}.tar.gz";
     hash = "sha256-6WPbdkT9IsX0Q8mF2vLBJMktEES8tU45JztOPepAL0o=";
     stripRoot = false;
   };
@@ -72,10 +72,12 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     inherit (ocaml.meta) platforms;
     description = "Auto-generated low-level OCaml bindings for EverCrypt/HACL*";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.ulrikstrid ];
   };
-}
+})
