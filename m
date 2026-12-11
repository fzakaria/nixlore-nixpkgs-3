From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ppx_marshal: update for gendarme encoders
Date: Fri, 11 Dec 2026 19:48:29 +0000
Message-ID: <600981.patch.e37314cb3ecd@nixpkgs.nixlore.dev>
In-Reply-To: <600981@nixpkgs.nixlore.dev>
References: <600981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600981/commits/e37314cb3ecda2b3169f1d1256ed74735124cb8b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/ocaml-modules/ppx_marshal/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_marshal/default.nix b/pkgs/development/ocaml-modules/ppx_marshal/default.nix
index 2d86322cfa0e..ff29ce2d8d19 100644
--- a/pkgs/development/ocaml-modules/ppx_marshal/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_marshal/default.nix
@@ -2,9 +2,12 @@
   lib,
   buildDunePackage,
   gendarme,
+  gendarme-cbor,
   gendarme-csv,
   gendarme-ezjsonm,
-  gendarme-toml,
+  gendarme-msgpack,
+  gendarme-otoml,
+  gendarme-to-ml,
   gendarme-yaml,
   gendarme-yojson,
   ocaml,
@@ -24,9 +27,12 @@ buildDunePackage (finalAttrs: {
 
   buildInputs = [
     gendarme
+    gendarme-cbor
     gendarme-csv
     gendarme-ezjsonm
-    gendarme-toml
+    gendarme-msgpack
+    gendarme-otoml
+    gendarme-to-ml
     gendarme-yaml
     gendarme-yojson
     ppxlib
