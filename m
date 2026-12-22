From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/71] ocamlPackages.ocamlbuild: enable structuredAttrs, use tag
Date: Tue, 22 Dec 2026 14:05:15 +0000
Message-ID: <605990.patch.25278d5be7d5@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/25278d5be7d571c8f6ccf1864c4d10995847b9bc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140515.80VxiGfRhs3OpAKQVfhSrpKald93K4eWcdlRPEp9Wa0@z>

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
