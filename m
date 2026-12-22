From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/71] ocamlPackages.uunf: enable structuredAttrs, fix pname/version in src
Date: Tue, 22 Dec 2026 14:05:17 +0000
Message-ID: <605990.patch.a3531c0152a3@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/a3531c0152a3d9ee9aa4adf9e52dc7fe936e08be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140517.r3_457thSfBuyC7KrfaUp0YNAwqX3uLLLXbjdGeU76I@z>

---
 pkgs/development/ocaml-modules/uunf/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/uunf/default.nix b/pkgs/development/ocaml-modules/uunf/default.nix
index 81dffb5f1839..385a5e4cc4f2 100644
--- a/pkgs/development/ocaml-modules/uunf/default.nix
+++ b/pkgs/development/ocaml-modules/uunf/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   inherit version pname;
 
   src = fetchurl {
-    url = "${webpage}/releases/${pname}-${version}.tbz";
+    url = "${webpage}/releases/uunf-${finalAttrs.version}.tbz";
     inherit hash;
   };
 
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit (topkg) installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml module for normalizing Unicode text";
     homepage = webpage;
