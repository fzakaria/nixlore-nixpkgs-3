From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] ocamlPackages.linksem: enable strictDeps, structuredAttrs, use finalAttrs
Date: Sat, 19 Dec 2026 22:52:16 +0000
Message-ID: <604836.patch.79482ee9b479@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/79482ee9b4792cae83959b7b9a4003fac193a29f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225216.4s15hYo4vWqLjFljHgL8jBJJRdWtS5E_vVgw2nyWGhI@z>

---
 pkgs/development/ocaml-modules/linksem/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/linksem/default.nix b/pkgs/development/ocaml-modules/linksem/default.nix
index 4a575addf0b4..c20adc73b35c 100644
--- a/pkgs/development/ocaml-modules/linksem/default.nix
+++ b/pkgs/development/ocaml-modules/linksem/default.nix
@@ -7,26 +7,31 @@
   lem,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-linksem";
   version = "0.8";
 
   src = fetchFromGitHub {
     owner = "rems-project";
     repo = "linksem";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-7/YfDK3TruKCckMzAPLRrwBkHRJcX1S+AzXHWRxkZPA=";
   };
 
   nativeBuildInputs = [
     findlib
+    lem
     ocaml
   ];
 
   propagatedBuildInputs = [ lem ];
 
+  strictDeps = true;
+
   createFindlibDestdir = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/rems-project/linksem";
     description = "Formalisation of substantial parts of ELF linking and DWARF debug information";
@@ -35,4 +40,4 @@ stdenv.mkDerivation rec {
     platforms = ocaml.meta.platforms;
     broken = !(lib.versionAtLeast ocaml.version "4.07");
   };
-}
+})
