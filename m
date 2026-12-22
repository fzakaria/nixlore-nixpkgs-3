From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/71] ocamlPackages.react: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:46 +0000
Message-ID: <605990.patch.c137190cc873@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/c137190cc8730622a9c251b0062d91246eb69b0d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140446.KFcFj3Yq6zJAmr7CkAiXmADrgKdY2HeFN3wPpUjftG0@z>

---
 pkgs/development/ocaml-modules/react/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/react/default.nix b/pkgs/development/ocaml-modules/react/default.nix
index 34591bfc0d28..28ee68c94810 100644
--- a/pkgs/development/ocaml-modules/react/default.nix
+++ b/pkgs/development/ocaml-modules/react/default.nix
@@ -8,12 +8,12 @@
   ocamlbuild,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml-react";
   version = "1.2.2";
 
   src = fetchurl {
-    url = "https://erratique.ch/software/react/releases/react-${version}.tbz";
+    url = "https://erratique.ch/software/react/releases/react-${finalAttrs.version}.tbz";
     hash = "sha256-xK3TFdbx8VPRFe58qN1gwSZf9NQIwmYSX8tRJP0ij5k=";
   };
 
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://erratique.ch/software/react";
     description = "Applicative events and signals for OCaml";
@@ -37,4 +39,4 @@ stdenv.mkDerivation rec {
       gal_bolle
     ];
   };
-}
+})
