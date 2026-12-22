From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/71] ocamlPackages.augeas: enable strictDeps, structuredAttrs
Date: Tue, 22 Dec 2026 14:05:01 +0000
Message-ID: <605990.patch.b510c5c2c336@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/b510c5c2c33660065b436c5f03b142f5b7ad5d25
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140501.E1VO2iOenMwuf-Nsm2vcMWHrraq6YyoZ1DyK7wKK-Og@z>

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
