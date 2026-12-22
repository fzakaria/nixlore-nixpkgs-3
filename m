From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/71] ocamlPackages.fpath: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:21 +0000
Message-ID: <605990.patch.334b0999d50a@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/334b0999d50a9dfb42381f1a8434f4d5b75834c6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140421.Xc1nRS4T98uys40JIWxWvL53wdY-K_uQrhfpIQPsFjc@z>

---
 pkgs/development/ocaml-modules/fpath/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fpath/default.nix b/pkgs/development/ocaml-modules/fpath/default.nix
index 9e76ac4d1e76..06cb6ab017aa 100644
--- a/pkgs/development/ocaml-modules/fpath/default.nix
+++ b/pkgs/development/ocaml-modules/fpath/default.nix
@@ -9,12 +9,12 @@
   astring,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-fpath";
   version = "0.7.3";
 
   src = fetchurl {
-    url = "https://erratique.ch/software/fpath/releases/fpath-${version}.tbz";
+    url = "https://erratique.ch/software/fpath/releases/fpath-${finalAttrs.version}.tbz";
     hash = "sha256-ErCP8ZLQN9m21p6coZ0dOFGE8gsyN8JyMeQ3rIGs5w8=";
   };
 
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
 
   inherit (topkg) buildPhase installPhase;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml module for handling file system paths with POSIX and Windows conventions";
     homepage = "https://erratique.ch/software/fpath";
@@ -40,4 +42,4 @@ stdenv.mkDerivation rec {
     inherit (ocaml.meta) platforms;
     broken = lib.versionOlder ocaml.version "4.03";
   };
-}
+})
