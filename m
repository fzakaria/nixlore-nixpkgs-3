From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/71] ocamlPackages.ocaml_libvirt: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:37 +0000
Message-ID: <605990.patch.e7003d1b912d@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/e7003d1b912dcd571b262f71740640a2a77c1dd1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140437.eznXGt5_T3by16paWK5MCzaL0adgB2K663ONQ_MO4qM@z>

---
 pkgs/development/ocaml-modules/ocaml-libvirt/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
index 018acd1ed20d..11a30817f256 100644
--- a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
@@ -10,14 +10,14 @@
   perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml-libvirt";
   version = "0.6.1.5";
 
   src = fetchFromGitLab {
     owner = "libvirt";
     repo = "libvirt-ocaml";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-U7j/SpHeL/GwdmUp20XqFyKtz0JcfMRfx56caWdt83Y=";
   };
 
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     mkdir -p $OCAMLFIND_DESTDIR/stublibs
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OCaml bindings for libvirt";
     homepage = "https://libvirt.org/ocaml/";
@@ -52,4 +54,4 @@ stdenv.mkDerivation rec {
     inherit (ocaml.meta) platforms;
     broken = !(lib.versionAtLeast ocaml.version "4.02");
   };
-}
+})
