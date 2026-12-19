From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] ocamlPackages.augeas: enable strictDeps, structuredAttrs
Date: Sat, 19 Dec 2026 22:52:14 +0000
Message-ID: <604836.patch.b6f8ca7baad4@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/b6f8ca7baad48709790d83e0b43e44f68c9bd932
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225214.bydwYOMlwXEnY0S_RK-e3byGezuqbU7n9JjkWXP9QWc@z>

---
 pkgs/development/ocaml-modules/augeas/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/augeas/default.nix b/pkgs/development/ocaml-modules/augeas/default.nix
index 6fa4caa6e1ac..95f99fc9ba7c 100644
--- a/pkgs/development/ocaml-modules/augeas/default.nix
+++ b/pkgs/development/ocaml-modules/augeas/default.nix
@@ -35,18 +35,22 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoreconfHook
     makeWrapper
+    findlib
+    ocaml
     pkg-config
   ];
 
   buildInputs = [
-    ocaml
-    findlib
     augeas
     libxml2
   ];
 
+  strictDeps = true;
+
   createFindlibDestdir = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://people.redhat.com/~rjones/augeas/";
     description = "OCaml bindings for Augeas";
