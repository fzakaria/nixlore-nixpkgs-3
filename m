From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mopsa: 1.1 -> 1.2-unstable-2026-10-02
Date: Tue, 29 Dec 2026 22:27:40 +0000
Message-ID: <609176.patch.3e50cd2f6c79@nixpkgs.nixlore.dev>
In-Reply-To: <609176@nixpkgs.nixlore.dev>
References: <609176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609176/commits/3e50cd2f6c7956dd40b77066ea40a13af84373b6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229222740.dCh-ycQEESQZdtzyu8l7mQvRVXFUB4wPkL1J6ua9WP4@z>

diff: https://gitlab.com/mopsa/mopsa-analyzer/-/compare/v1.1...f168a9c025738d4940cfb6a281dde258c871da73
---
 pkgs/development/ocaml-modules/mopsa/default.nix | 9 ++++++---
 pkgs/top-level/ocaml-packages.nix                | 2 +-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mopsa/default.nix b/pkgs/development/ocaml-modules/mopsa/default.nix
index cdcc477feaf1..306b7e061933 100644
--- a/pkgs/development/ocaml-modules/mopsa/default.nix
+++ b/pkgs/development/ocaml-modules/mopsa/default.nix
@@ -8,6 +8,7 @@
   flint,
   mpfr,
   pplite,
+  qcheck-core,
   ocaml,
   menhir,
   apron,
@@ -19,15 +20,15 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mopsa";
-  version = "1.1";
+  version = "1.2-unstable-2026-10-02";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchFromGitLab {
     owner = "mopsa";
     repo = "mopsa-analyzer";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-lO5dtGAl1dq8oJco/hPXrAbN05rKc62Zrci/8CLrQ0c=";
+    rev = "f168a9c025738d4940cfb6a281dde258c871da73";
+    hash = "sha256-g4clKiGt2jMQ6VuOENRfYk9WYTUFukITMVFnRDjScPE=";
   };
 
   nativeBuildInputs = [
@@ -51,6 +52,8 @@ buildDunePackage (finalAttrs: {
     zarith
   ];
 
+  checkInputs = [ qcheck-core ];
+
   postPatch = ''
     patchShebangs bin
   '';
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 47080e2e811f..a5aa07c1c1c1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1429,7 +1429,7 @@ let
         monolith = callPackage ../development/ocaml-modules/monolith { };
 
         mopsa = callPackage ../development/ocaml-modules/mopsa {
-          inherit (pkgs.llvmPackages_19) clang libclang libllvm;
+          inherit (pkgs.llvmPackages_22) clang libclang libllvm;
           inherit (pkgs) flint;
         };
 
