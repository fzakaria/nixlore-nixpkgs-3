From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/71] ocamlPackages.linksem: enable strictDeps, structuredAttrs, use finalAttrs, remove meta.broken
Date: Tue, 22 Dec 2026 14:05:02 +0000
Message-ID: <605990.patch.210aaafaf66e@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/210aaafaf66ea10a8672bf8640bae2f6fb093775
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/linksem/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/linksem/default.nix b/pkgs/development/ocaml-modules/linksem/default.nix
index 4a575addf0b4..aaa0230f2626 100644
--- a/pkgs/development/ocaml-modules/linksem/default.nix
+++ b/pkgs/development/ocaml-modules/linksem/default.nix
@@ -7,32 +7,36 @@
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
     maintainers = [ ];
     license = lib.licenses.bsd2;
     platforms = ocaml.meta.platforms;
-    broken = !(lib.versionAtLeast ocaml.version "4.07");
   };
-}
+})
