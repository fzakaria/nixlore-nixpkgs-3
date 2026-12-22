From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/71] ocamlPackages.ocamlscript: enable strictDeps, structuredAttrs, modernize, remove meta.broken
Date: Tue, 22 Dec 2026 14:05:08 +0000
Message-ID: <605990.patch.d562541daa58@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/d562541daa5802b95a6e153c3d66ef90ab4d8d0f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/ocamlscript/default.nix            | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlscript/default.nix b/pkgs/development/tools/ocaml/ocamlscript/default.nix
index 0c2084630dee..d9a20b895478 100644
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
@@ -29,13 +32,14 @@ stdenv.mkDerivation rec {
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
     maintainers = [ lib.maintainers.vbgl ];
     mainProgram = "ocamlscript";
-    broken = !(lib.versionAtLeast ocaml.version "4.08");
   };
-}
+})
