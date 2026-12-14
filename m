From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ppx_deriving_hash: remove legacy patch
Date: Mon, 14 Dec 2026 20:31:25 +0000
Message-ID: <602474.patch.66753d5e5409@nixpkgs.nixlore.dev>
In-Reply-To: <602474@nixpkgs.nixlore.dev>
References: <602474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602474/commits/66753d5e5409037e5073d5523b61090f95f6524b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_deriving_hash/default.nix           | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix
index 59e9993ac919..0357d11c7e05 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix
@@ -31,14 +31,6 @@ buildDunePackage (finalAttrs: {
     inherit (param) hash;
   };
 
-  # OCaml 5.5 allocates in these two polymorphic recursive list tests.
-  postPatch = lib.optionalString (lib.versionAtLeast finalAttrs.version "0.1.4") ''
-    sed -i '/"list2" >::/i #if OCAML_VERSION < (5, 5, 0) || OCAML_VERSION >= (5, 6, 0)' test/alloc.ml
-    sed -i '/"list2" >::/a #endif' test/alloc.ml
-    sed -i '/"list" >::/i #if OCAML_VERSION < (5, 5, 0) || OCAML_VERSION >= (5, 6, 0)' test/giltho/alloc.ml
-    sed -i '/"list" >::/a #endif' test/giltho/alloc.ml
-  '';
-
   propagatedBuildInputs = [
     ppxlib
     ppx_deriving
