From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildDunePackage: add support for pre and post phase hooks
Date: Sat, 03 Nov 2018 12:33:35 +0000
Message-ID: <49684.patch.406405d8bd41@nixpkgs.nixlore.dev>
In-Reply-To: <49684@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684/commits/406405d8bd419627114217a8c9f08593adff1372
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/build-support/ocaml/dune.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 8fda4d76c43c..3426f8e957d9 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -9,9 +9,21 @@ else
 
 stdenv.mkDerivation ({
 
-  buildPhase = "dune build -p ${pname}";
-  checkPhase = "dune runtest -p ${pname}";
-  inherit (dune) installPhase;
+  buildPhase = ''
+    runHook preBuild
+    dune build -p ${pname}
+    runHook postBuild
+  '';
+  checkPhase = ''
+    runHook preCheck
+    dune runtest -p ${pname}
+    runHook postCheck
+  '';
+  installPhase = ''
+    runHook preInstall
+    ${dune.installPhase}
+    runHook postInstall
+  '';
 
   meta.platform = ocaml.meta.platform;
 
