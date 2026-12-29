From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.mopsa: fix build inputs
Date: Tue, 29 Dec 2026 22:27:41 +0000
Message-ID: <609176.patch.5747990c403e@nixpkgs.nixlore.dev>
In-Reply-To: <609176@nixpkgs.nixlore.dev>
References: <609176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609176/commits/5747990c403e49aed5288ec50d849c877c14f121
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mopsa/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mopsa/default.nix b/pkgs/development/ocaml-modules/mopsa/default.nix
index 306b7e061933..4512ddd613a0 100644
--- a/pkgs/development/ocaml-modules/mopsa/default.nix
+++ b/pkgs/development/ocaml-modules/mopsa/default.nix
@@ -38,13 +38,14 @@ buildDunePackage (finalAttrs: {
   ];
 
   buildInputs = [
-    arg-complete
     camlidl
     mpfr
+    qcheck-core
   ];
 
   propagatedBuildInputs = [
     apron
+    arg-complete
     flint
     libclang
     pplite
@@ -52,8 +53,6 @@ buildDunePackage (finalAttrs: {
     zarith
   ];
 
-  checkInputs = [ qcheck-core ];
-
   postPatch = ''
     patchShebangs bin
   '';
