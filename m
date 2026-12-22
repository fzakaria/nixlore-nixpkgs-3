From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/71] ocamlPackages.jsonm: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:29 +0000
Message-ID: <605990.patch.29c7c7dbf740@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/29c7c7dbf740d2b406ad0edbc22c1b5a20da45e1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140429.kPKWdpmkmm_rYQBpyakQy-XbjVp37kGqvpJPHeB_Gzs@z>

---
 pkgs/development/ocaml-modules/jsonm/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/jsonm/default.nix b/pkgs/development/ocaml-modules/jsonm/default.nix
index dc84d57ea402..605f180ae358 100644
--- a/pkgs/development/ocaml-modules/jsonm/default.nix
+++ b/pkgs/development/ocaml-modules/jsonm/default.nix
@@ -9,12 +9,12 @@
   uutf,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-jsonm";
   version = "1.0.2";
 
   src = fetchurl {
-    url = "https://erratique.ch/software/jsonm/releases/jsonm-${version}.tbz";
+    url = "https://erratique.ch/software/jsonm/releases/jsonm-${finalAttrs.version}.tbz";
     hash = "sha256-6ikjn+tAUyAd8+Hm0nws4SOIKsRljhyL6plYvhGKe9Y=";
   };
 
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml non-blocking streaming codec to decode and encode the JSON data format";
     homepage = "https://erratique.ch/software/jsonm";
@@ -39,4 +41,4 @@ stdenv.mkDerivation rec {
     mainProgram = "jsontrip";
     inherit (ocaml.meta) platforms;
   };
-}
+})
