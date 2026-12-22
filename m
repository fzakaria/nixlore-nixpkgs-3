From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/71] ocamlPackages.gg: enable structuredAttrs, use finalAttrs, remove meta.broken
Date: Tue, 22 Dec 2026 14:04:23 +0000
Message-ID: <605990.patch.f79989fa4e55@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/f79989fa4e5537bd9c94776db5656b26bc8ee491
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gg/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gg/default.nix b/pkgs/development/ocaml-modules/gg/default.nix
index 8edca897ec1f..63ddb83ce9a9 100644
--- a/pkgs/development/ocaml-modules/gg/default.nix
+++ b/pkgs/development/ocaml-modules/gg/default.nix
@@ -10,16 +10,13 @@
 
 let
   homepage = "https://erratique.ch/software/gg";
-  version = "1.0.0";
 in
-
-stdenv.mkDerivation {
-
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-gg";
-  inherit version;
+  version = "1.0.0";
 
   src = fetchurl {
-    url = "${homepage}/releases/gg-${version}.tbz";
+    url = "${homepage}/releases/gg-${finalAttrs.version}.tbz";
     hash = "sha256-kQ1nhBnTrYxeGMvaX/tZmnvmVfozO7PNt5qdMJG860g=";
   };
 
@@ -35,6 +32,8 @@ stdenv.mkDerivation {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Basic types for computer graphics in OCaml";
     longDescription = ''
@@ -47,6 +46,5 @@ stdenv.mkDerivation {
     inherit (ocaml.meta) platforms;
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.jirkamarsik ];
-    broken = !(lib.versionAtLeast ocaml.version "4.08");
   };
-}
+})
