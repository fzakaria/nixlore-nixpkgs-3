From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/71] ocamlPackages.ocaml_expat: enable structuredAttrs, use finalAttrs, --replace-fail
Date: Tue, 22 Dec 2026 14:04:36 +0000
Message-ID: <605990.patch.366a7655b80e@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/366a7655b80ec7b3d93196e6a68d213b559777b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140436.TfG9ZNAOtlin4T-2wKgUPpbUliLdD3HPFOCbdhSPY98@z>

---
 pkgs/development/ocaml-modules/expat/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/expat/default.nix b/pkgs/development/ocaml-modules/expat/default.nix
index 50cc3fc9a0b3..99fd833e37eb 100644
--- a/pkgs/development/ocaml-modules/expat/default.nix
+++ b/pkgs/development/ocaml-modules/expat/default.nix
@@ -8,19 +8,19 @@
   ounit,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-expat";
   version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "whitequark";
     repo = "ocaml-expat";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-eDA6MUcztaI+fpunWBdanNnPo9Y5gvbj/ViVcxYYEBg=";
   };
 
   prePatch = ''
-    substituteInPlace Makefile --replace "gcc" "\$(CC)"
+    substituteInPlace Makefile --replace-fail "gcc" "\$(CC)"
   '';
 
   nativeBuildInputs = [
@@ -37,12 +37,14 @@ stdenv.mkDerivation rec {
 
   createFindlibDestdir = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml wrapper for the Expat XML parsing library";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     inherit (ocaml.meta) platforms;
     broken = !(lib.versionAtLeast ocaml.version "4.02");
   };
-}
+})
