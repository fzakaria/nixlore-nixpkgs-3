From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] ocamlPackages.ocamlbuild: enable structuredAttrs, use tag
Date: Sat, 19 Dec 2026 22:52:31 +0000
Message-ID: <604836.patch.1370f351acb7@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/1370f351acb730b72964ae5bf32ee535c002ff1b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225231.mEZajdnPiyPy6QBsGMhXJxl_cjOR3RiY6sfwpKbhn4Y@z>

---
 pkgs/development/tools/ocaml/ocamlbuild/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/ocamlbuild/default.nix b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
index 29a567c51356..fb93d42f24d8 100644
--- a/pkgs/development/tools/ocaml/ocamlbuild/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ocaml";
     repo = "ocamlbuild";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash =
       {
         "0.14.3" = "sha256-dfcNu4ugOYu/M0rRQla7lXum/g1UzncdLGmpPYo0QUM=";
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postConfigure
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Build system with builtin rules to easily build most OCaml projects";
     homepage = "https://github.com/ocaml/ocamlbuild/";
