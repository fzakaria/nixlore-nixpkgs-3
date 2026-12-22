From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/71] ocamlPackages.iso8601: enable structuredAttrs, use finalAttrs, use tag
Date: Tue, 22 Dec 2026 14:04:27 +0000
Message-ID: <605990.patch.dbe7dfbdd83c@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/dbe7dfbdd83cb2f153fbaa1a8ea380eb1e28245d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140427.L98PP0TBTdWjdxxPi0RbC1uudFbCjBZ3FnbU0LffAng@z>

---
 pkgs/development/ocaml-modules/iso8601/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/iso8601/default.nix b/pkgs/development/ocaml-modules/iso8601/default.nix
index 2bca0a8f07c6..a4157988d0b1 100644
--- a/pkgs/development/ocaml-modules/iso8601/default.nix
+++ b/pkgs/development/ocaml-modules/iso8601/default.nix
@@ -7,14 +7,14 @@
   ocamlbuild,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml-iso8601";
   version = "0.2.5";
 
   src = fetchFromGitHub {
     owner = "sagotch";
     repo = "ISO8601.ml";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-QWjZ+2AjvXnnRVenbyCG/hSjfW53bHiftQUtWpK/7I8=";
   };
 
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
 
   createFindlibDestdir = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://ocaml-community.github.io/ISO8601.ml/";
     description = "ISO 8601 and RFC 3999 date parsing for OCaml";
@@ -35,4 +37,4 @@ stdenv.mkDerivation rec {
     platforms = ocaml.meta.platforms or [ ];
     maintainers = with lib.maintainers; [ vbgl ];
   };
-}
+})
