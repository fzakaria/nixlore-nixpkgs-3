From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] ocamlPackages.uunf: enable structuredAttrs, fix pname/version in src
Date: Sat, 19 Dec 2026 22:52:39 +0000
Message-ID: <604836.patch.243b75360dbf@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/243b75360dbf82b8ff2329c7863fe8c21e370ced
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225239.LLxtzhyUrOu6UMRK_K12seJLPIj7traM4-74IXq8rZU@z>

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
