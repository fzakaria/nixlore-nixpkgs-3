From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/71] ocamlPackages.rresult: enable structuredAttrs, use finalAttrs, remove meta.broken
Date: Tue, 22 Dec 2026 14:04:47 +0000
Message-ID: <605990.patch.d1a9bc55f7a5@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/d1a9bc55f7a5248c7e531993067cab5186a76702
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/rresult/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/rresult/default.nix b/pkgs/development/ocaml-modules/rresult/default.nix
index a2fc0a2270a6..c56cb00e7dd2 100644
--- a/pkgs/development/ocaml-modules/rresult/default.nix
+++ b/pkgs/development/ocaml-modules/rresult/default.nix
@@ -9,11 +9,11 @@
   result,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-rresult";
   version = "0.7.0";
   src = fetchurl {
-    url = "https://erratique.ch/software/rresult/releases/rresult-${version}.tbz";
+    url = "https://erratique.ch/software/rresult/releases/rresult-${finalAttrs.version}.tbz";
     hash = "sha256-Eap/W4NGDmBDHjFU4+MsBx1G4VHqV2DPJDd4Bb+XVUA=";
   };
 
@@ -31,12 +31,13 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     license = lib.licenses.isc;
     homepage = "https://erratique.ch/software/rresult";
     description = "Result value combinators for OCaml";
     maintainers = [ lib.maintainers.vbgl ];
     inherit (ocaml.meta) platforms;
-    broken = !(lib.versionAtLeast ocaml.version "4.07");
   };
-}
+})
