From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/71] ocamlPackages.zipc: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:05:00 +0000
Message-ID: <605990.patch.fea711115540@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/fea7111155405c511779e5a62ba06d9156d5a076
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140500._lJfT-kXZfurZ7bWfLEhiL5p266T78Di1aWQdOt4AyE@z>

---
 pkgs/development/ocaml-modules/zipc/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/zipc/default.nix b/pkgs/development/ocaml-modules/zipc/default.nix
index 7f983a68a022..4bf7e2d05036 100644
--- a/pkgs/development/ocaml-modules/zipc/default.nix
+++ b/pkgs/development/ocaml-modules/zipc/default.nix
@@ -9,12 +9,12 @@
   cmdliner,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-zipc";
   version = "0.2.0";
 
   src = fetchurl {
-    url = "https://erratique.ch/software/zipc/releases/zipc-${version}.tbz";
+    url = "https://erratique.ch/software/zipc/releases/zipc-${finalAttrs.version}.tbz";
     hash = "sha256-YQqkCURwrJgFH0+zgfket25zJQ4w+Tcc1mTSrDuWRt0=";
   };
 
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "ZIP archive and deflate codec for OCaml";
     homepage = "https://erratique.ch/software/zipc";
@@ -40,4 +42,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.vbgl ];
     broken = !(lib.versionAtLeast ocaml.version "4.14");
   };
-}
+})
