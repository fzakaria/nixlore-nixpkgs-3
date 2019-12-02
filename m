From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Cleanup
Date: Mon, 02 Dec 2019 06:11:43 +0000
Message-ID: <74821.patch.4f3e9223843d@nixpkgs.nixlore.dev>
In-Reply-To: <74821@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821/commits/4f3e9223843d2ae823edc37b58d326748906241b
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conduit/default.nix | 3 +--
 pkgs/development/ocaml-modules/conduit/lwt.nix     | 2 +-
 pkgs/development/ocaml-modules/ipaddr/default.nix  | 1 -
 pkgs/development/ocaml-modules/macaddr/default.nix | 1 -
 4 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/conduit/default.nix b/pkgs/development/ocaml-modules/conduit/default.nix
index 53025b62c5c2..fea302f84f0a 100644
--- a/pkgs/development/ocaml-modules/conduit/default.nix
+++ b/pkgs/development/ocaml-modules/conduit/default.nix
@@ -21,7 +21,6 @@ buildDunePackage rec {
     description = "Network connection library for TCP and SSL";
     license = stdenv.lib.licenses.isc;
     maintainers = with stdenv.lib.maintainers; [ alexfmpe vbgl ];
-    inherit (ocaml.meta) platforms;
-	  inherit (src.meta) homepage;
+    inherit (src.meta) homepage;
   };
 }
diff --git a/pkgs/development/ocaml-modules/conduit/lwt.nix b/pkgs/development/ocaml-modules/conduit/lwt.nix
index 2042879de684..2eb225d88b6e 100644
--- a/pkgs/development/ocaml-modules/conduit/lwt.nix
+++ b/pkgs/development/ocaml-modules/conduit/lwt.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildDunePackage, ppx_sexp_conv, sexplib, conduit, ocaml_lwt }:
+{ stdenv, buildDunePackage, ppx_sexp_conv, conduit, ocaml_lwt }:
 
 if !stdenv.lib.versionAtLeast conduit.version "1.0"
 then conduit
diff --git a/pkgs/development/ocaml-modules/ipaddr/default.nix b/pkgs/development/ocaml-modules/ipaddr/default.nix
index a6d908362665..3bb12eb6d017 100644
--- a/pkgs/development/ocaml-modules/ipaddr/default.nix
+++ b/pkgs/development/ocaml-modules/ipaddr/default.nix
@@ -19,7 +19,6 @@ buildDunePackage rec {
     homepage = https://github.com/mirage/ocaml-ipaddr;
     description = "A library for manipulation of IP (and MAC) address representations ";
     license = licenses.isc;
-    inherit (ocaml.meta) platforms;
     maintainers = with maintainers; [ alexfmpe ericbmerritt ];
   };
 }
diff --git a/pkgs/development/ocaml-modules/macaddr/default.nix b/pkgs/development/ocaml-modules/macaddr/default.nix
index 8385b2132d91..cbcd656f7cb0 100644
--- a/pkgs/development/ocaml-modules/macaddr/default.nix
+++ b/pkgs/development/ocaml-modules/macaddr/default.nix
@@ -25,7 +25,6 @@ buildDunePackage rec {
     homepage = https://github.com/mirage/ocaml-ipaddr;
     description = "A library for manipulation of MAC address representations";
     license = licenses.isc;
-    inherit (ocaml.meta) platforms;
     maintainers = [ maintainers.alexfmpe ];
   };
 }
