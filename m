From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] ocamlPackages.magic: enable strictDeps, structuredAttrs
Date: Sat, 19 Dec 2026 22:52:17 +0000
Message-ID: <604836.patch.97acd0fcee3d@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/97acd0fcee3d4240b841c4da16b139b6a687d0ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225217.nLe_bTvk6aUMi0Vuv_j3Gj8yRbLjmXCcjDtYncYLmpw@z>

---
 pkgs/development/ocaml-modules/magic/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/magic/default.nix b/pkgs/development/ocaml-modules/magic/default.nix
index 68121ef2ee5e..6ff43b6924ae 100644
--- a/pkgs/development/ocaml-modules/magic/default.nix
+++ b/pkgs/development/ocaml-modules/magic/default.nix
@@ -21,13 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   createFindlibDestdir = true;
 
-  nativeBuildInputs = [ which ];
-  buildInputs = [
-    ocaml
+  nativeBuildInputs = [
     findlib
+    ocaml
+    which
   ];
   propagatedBuildInputs = [ file ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/Chris00/ocaml-magic";
     description = "Bindings for libmagic";
