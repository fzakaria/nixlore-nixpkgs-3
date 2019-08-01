From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Suggested changes
Date: Thu, 01 Aug 2019 08:56:21 +0000
Message-ID: <65715.patch.6ef367a5e8cd@nixpkgs.nixlore.dev>
In-Reply-To: <65715@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715/commits/6ef367a5e8cdad4e9195d027b51c534b0a8d7c5b
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/oasis.nix                |  2 +-
 pkgs/development/ocaml-modules/tcslib/default.nix | 14 +++++++-------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
index 2ada920338e0..7ad761bde283 100644
--- a/pkgs/build-support/ocaml/oasis.nix
+++ b/pkgs/build-support/ocaml/oasis.nix
@@ -1,6 +1,6 @@
 { buildOcaml, ocaml_oasis }:
 
-{ name, version, buildInputs ? [], ...
+{ buildInputs ? [], ...
 }@args:
 
 buildOcaml (args // {
diff --git a/pkgs/development/ocaml-modules/tcslib/default.nix b/pkgs/development/ocaml-modules/tcslib/default.nix
index 40481c899372..7eafb2e69930 100644
--- a/pkgs/development/ocaml-modules/tcslib/default.nix
+++ b/pkgs/development/ocaml-modules/tcslib/default.nix
@@ -1,25 +1,25 @@
-{ stdenv, fetchFromGitHub, ocamlPackages, buildOasisPackage }:
+{ lib, fetchFromGitHub, ocamlPackages, buildOasisPackage, ounit, ocaml_extlib, num }:
 
 buildOasisPackage rec {
   name = "tcslib";
-  version = "v0.3";
+  version = "0.3";
 
   minimumSupportedOCamlVersion = "4.03.0";
 
   src = fetchFromGitHub {
     owner  = "tcsprojects";
     repo   = "tcslib";
-    rev    = version;
+    rev    = "v${version}";
     sha256 = "05g6m82blsccq8wx8knxv6a5fzww7hi624jx91f9h87nk2fsplhi";
   };
 
-  buildInputs = with ocamlPackages; [ ounit ];
-  propagatedBuildInputs = with ocamlPackages; [ ocaml_extlib num ];
+  buildInputs = [ ounit ];
+  propagatedBuildInputs = [ ocaml_extlib num ];
 
   meta = {
     homepage = https://github.com/tcsprojects/tcslib;
     description = "A multi-purpose library for OCaml";
-    license = stdenv.lib.licenses.bsd3;
-    maintainers = with stdenv.lib.maintainers; [ mgttlinger ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mgttlinger ];
   };
 }
