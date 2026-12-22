From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/71] ocamlPackages.webbrowser: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:57 +0000
Message-ID: <605990.patch.342c6503ff13@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/342c6503ff13ee0210d15fcfd73effa38f4ab0f9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140457.aCj0H9E-psFf-Safz9Bu9mjqpLhFlKPMlsIiEyfkyCk@z>

---
 pkgs/development/ocaml-modules/webbrowser/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/webbrowser/default.nix b/pkgs/development/ocaml-modules/webbrowser/default.nix
index d72d7b8e5281..5619808cb582 100644
--- a/pkgs/development/ocaml-modules/webbrowser/default.nix
+++ b/pkgs/development/ocaml-modules/webbrowser/default.nix
@@ -12,11 +12,11 @@
   rresult,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-webbrowser";
   version = "0.6.2";
   src = fetchurl {
-    url = "https://erratique.ch/software/webbrowser/releases/webbrowser-${version}.tbz";
+    url = "https://erratique.ch/software/webbrowser/releases/webbrowser-${finalAttrs.version}.tbz";
     hash = "sha256-4SYAf1Qo7aUiCp5587wO1VvjcQHP3NBXeFfAaHE/s+A=";
   };
 
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Open and reload URIs in browsers from OCaml";
     homepage = "https://erratique.ch/software/webbrowser";
@@ -46,4 +48,4 @@ stdenv.mkDerivation rec {
     mainProgram = "browse";
     inherit (ocaml.meta) platforms;
   };
-}
+})
