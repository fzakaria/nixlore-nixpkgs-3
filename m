From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/71] ocamlPackages.cmarkit: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:13 +0000
Message-ID: <605990.patch.4667a7d28c2e@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/4667a7d28c2eda1d027d1695a0483b48322433e1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140413._-RZm_yfawXas7kqs7KOTVh3tIZNWn2mP1lHCElb7gg@z>

---
 pkgs/development/ocaml-modules/cmarkit/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cmarkit/default.nix b/pkgs/development/ocaml-modules/cmarkit/default.nix
index dc86c36ff05b..22ca0d896937 100644
--- a/pkgs/development/ocaml-modules/cmarkit/default.nix
+++ b/pkgs/development/ocaml-modules/cmarkit/default.nix
@@ -9,12 +9,12 @@
   topkg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cmarkit";
   version = "0.4.0";
 
   src = fetchurl {
-    url = "https://erratique.ch/software/cmarkit/releases/cmarkit-${version}.tbz";
+    url = "https://erratique.ch/software/cmarkit/releases/cmarkit-${finalAttrs.version}.tbz";
     hash = "sha256-15C1aYXp5JBXUeb1KatPXphs/iBHXSiZ2tgO8FVf/jc=";
   };
 
@@ -34,13 +34,15 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "CommonMark parser and renderer for OCaml";
     homepage = "https://erratique.ch/software/cmarkit";
-    changelog = "https://github.com/dbuenzli/cmarkit/blob/v${version}/CHANGES.md";
+    changelog = "https://github.com/dbuenzli/cmarkit/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.isc;
     maintainers = [ ];
     inherit (ocaml.meta) platforms;
     broken = lib.versionOlder ocaml.version "4.14.0";
   };
-}
+})
