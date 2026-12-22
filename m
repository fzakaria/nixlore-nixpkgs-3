From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/71] ocamlPackages.fontconfig: enable structuredAttrs, use --replace-fail
Date: Tue, 22 Dec 2026 14:04:20 +0000
Message-ID: <605990.patch.7152806fe0a3@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/7152806fe0a3c387c61a8240a25b1ae758baed29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/fontconfig/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fontconfig/default.nix b/pkgs/development/ocaml-modules/fontconfig/default.nix
index 12f52dba995d..1b56fb049ae0 100644
--- a/pkgs/development/ocaml-modules/fontconfig/default.nix
+++ b/pkgs/development/ocaml-modules/fontconfig/default.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation {
 
   postPatch = lib.optionalString (lib.versionAtLeast ocaml.version "4.03") ''
     substituteInPlace extract_consts.ml \
-      --replace String.lowercase String.lowercase_ascii \
-      --replace String.capitalize String.capitalize_ascii
+      --replace-fail String.lowercase String.lowercase_ascii \
+      --replace-fail String.capitalize String.capitalize_ascii
   '';
 
   nativeBuildInputs = [
@@ -37,6 +37,8 @@ stdenv.mkDerivation {
     "OCAML_HAVE_OCAMLOPT=yes"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Fontconfig bindings for OCaml";
     homepage = "https://github.com/flh/ocaml-fontconfig";
