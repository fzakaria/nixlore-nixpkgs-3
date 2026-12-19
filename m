From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] ocamlPackages.apron: enable strictDeps, structuredAttrs
Date: Sat, 19 Dec 2026 22:52:20 +0000
Message-ID: <604836.patch.588e7c9028b6@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/588e7c9028b634c5888c87c5a7709026908d8906
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225220.PYNajVVaMsl_FdmZe1NzQZgSTIavCftVj7wbMHnzgPM@z>

---
 pkgs/development/ocaml-modules/apron/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/apron/default.nix b/pkgs/development/ocaml-modules/apron/default.nix
index 1a11ecff9fc1..77b8e349b90e 100644
--- a/pkgs/development/ocaml-modules/apron/default.nix
+++ b/pkgs/development/ocaml-modules/apron/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    camlidl
     ocaml
     findlib
     perl
@@ -41,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     mpfr
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
