From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] ocamlPackages.flint: 0.4.2 -> 0.5.0
Date: Thu, 17 Dec 2026 11:06:04 +0000
Message-ID: <603639.patch.0617facb63b8@nixpkgs.nixlore.dev>
In-Reply-To: <603639@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639/commits/0617facb63b812738722d0d1c333c74e75955287
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/flint/default.nix           | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/flint/default.nix b/pkgs/development/ocaml-modules/flint/default.nix
index c7b56fb2ecf3..5f2c1c44b08c 100644
--- a/pkgs/development/ocaml-modules/flint/default.nix
+++ b/pkgs/development/ocaml-modules/flint/default.nix
@@ -1,23 +1,29 @@
 {
   lib,
   buildDunePackage,
-  fetchzip,
+  fetchFromGitHub,
 
   flint-c,
   zarith,
   ctypes,
   dune-configurator,
+  camlid,
+  dune-site,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "flint";
-  version = "0.4.2";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
-  src = fetchzip {
-    url = "https://github.com/bobot/ocaml-flint/releases/download/0.4.2/flint-0.4.2.tbz";
-    hash = "sha256-dZiznSROdHrQdqgxu8wXtBiQE0gCnHQjbQ+QDzCdygo=";
+  minimalOCamlVersion = "4.14";
+
+  src = fetchFromGitHub {
+    owner = "bobot";
+    repo = "ocaml-flint";
+    tag = finalAttrs.version;
+    hash = "sha256-YYVQop5AijTzG4Pf31FsUT/jvlzOhvjpLQOv7je6IB8=";
   };
 
   dontConfigure = true; # ./configure directory
@@ -27,8 +33,15 @@ buildDunePackage (finalAttrs: {
     zarith
     ctypes
     dune-configurator
+    camlid
+  ];
+
+  checkInputs = [
+    dune-site
   ];
 
+  doCheck = true;
+
   meta = {
     description = "OCaml stubs for Flint2, Arb, Antic, Calcium";
     homepage = "https://github.com/bobot/ocaml-flint";
