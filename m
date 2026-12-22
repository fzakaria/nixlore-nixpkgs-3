From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/71] ocamlPackages.apron: enable strictDeps, structuredAttrs
Date: Tue, 22 Dec 2026 14:05:05 +0000
Message-ID: <605990.patch.ae04f4d7f4e5@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/ae04f4d7f4e5e92657ac67dec4d9ac5515ef011d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140505.ywSe0gdGuVOc9p0zUI-rseUU3w_2Oh9bKurgijUwwAg@z>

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
