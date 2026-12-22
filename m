From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/71] ocamlPackages.fmt: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:19 +0000
Message-ID: <605990.patch.e61ba752e198@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/e61ba752e198cb28ad8a19ff32b1cd8d7fc04a2c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140419.emI8EdrNLRsLyE1ti0JcwYouQY2kNUeHDdzs9QWcdbA@z>

---
 pkgs/development/ocaml-modules/fmt/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fmt/default.nix b/pkgs/development/ocaml-modules/fmt/default.nix
index b2d13cee9846..7579c9b37725 100644
--- a/pkgs/development/ocaml-modules/fmt/default.nix
+++ b/pkgs/development/ocaml-modules/fmt/default.nix
@@ -9,12 +9,12 @@
   cmdliner,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "0.11.0";
   pname = "ocaml${ocaml.version}-fmt";
 
   src = fetchurl {
-    url = "https://erratique.ch/software/fmt/releases/fmt-${version}.tbz";
+    url = "https://erratique.ch/software/fmt/releases/fmt-${finalAttrs.version}.tbz";
     hash = "sha256-hXz9R6VLUkKc2bPiZl5EFzzRvTtDW+znFy+YStU3ahs=";
   };
 
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://erratique.ch/software/fmt";
     license = lib.licenses.isc;
@@ -41,4 +43,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.vbgl ];
     broken = lib.versionOlder ocaml.version "4.08";
   };
-}
+})
