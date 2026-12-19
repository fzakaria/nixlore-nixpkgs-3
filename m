From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] ocamlPackages.ocamlscript: enable strictDeps, structuredAttrs, modernize
Date: Sat, 19 Dec 2026 22:52:33 +0000
Message-ID: <604836.patch.2da26d713db9@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/2da26d713db91f37e7feabeb6cb091f3c5582713
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225233.kK--cEes_ATC-uzkyM4Br7ewhMg6iDRwit4cLAs8WP8@z>

---
 .../development/tools/ocaml/ocamlscript/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlscript/default.nix b/pkgs/development/tools/ocaml/ocamlscript/default.nix
index 0c2084630dee..f313bca33520 100644
--- a/pkgs/development/tools/ocaml/ocamlscript/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlscript/default.nix
@@ -6,13 +6,14 @@
   findlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-ocamlscript";
   version = "3.0.0";
+
   src = fetchFromGitHub {
     owner = "mjambon";
     repo = "ocamlscript";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256:10xz8jknlmcgnf233nahd04q98ijnxpijhpvb8hl7sv94dgkvpql";
   };
 
@@ -21,6 +22,8 @@ stdenv.mkDerivation rec {
     findlib
   ];
 
+  strictDeps = true;
+
   patches = [ ./Makefile.patch ];
 
   buildFlags = [ "PREFIX=$(out)" ];
@@ -29,8 +32,10 @@ stdenv.mkDerivation rec {
   preInstall = "mkdir -p $out/bin";
   createFindlibDestdir = true;
 
+  __structuredAttrs = true;
+
   meta = {
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     license = lib.licenses.boost;
     inherit (ocaml.meta) platforms;
     description = "Natively-compiled OCaml scripts";
@@ -38,4 +43,4 @@ stdenv.mkDerivation rec {
     mainProgram = "ocamlscript";
     broken = !(lib.versionAtLeast ocaml.version "4.08");
   };
-}
+})
