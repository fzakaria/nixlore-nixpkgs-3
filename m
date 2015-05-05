From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] ocaml-text: 0.7.1 -> 0.8
Date: Tue, 05 May 2015 10:09:03 +0000
Message-ID: <7701.patch.d06dfe861d18@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701/commits/d06dfe861d18aa63301cb32dbf64b94bbab7ac33
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocaml-text/default.nix            | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-text/default.nix b/pkgs/development/ocaml-modules/ocaml-text/default.nix
index 9c84045de60d..64e0bb5ba010 100644
--- a/pkgs/development/ocaml-modules/ocaml-text/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-text/default.nix
@@ -1,11 +1,12 @@
-{stdenv, fetchurl, libiconv, ocaml, findlib, ncurses}:
+{ stdenv, fetchzip, libiconv, ocaml, findlib, ncurses }:
 
-stdenv.mkDerivation {
-  name = "ocaml-text-0.7.1";
+stdenv.mkDerivation rec {
+  name = "ocaml-text-${version}";
+  version = "0.8";
 
-  src = fetchurl {
-    url = "https://github.com/vbmithr/ocaml-text/archive/0.7.1.tar.gz";
-    sha256 = "0dn096q9gjfj7ibj237mb7lq0742a760zawka6i064qns727qwrg";
+  src = fetchzip {
+    url = "https://github.com/vbmithr/ocaml-text/archive/${version}.tar.gz";
+    sha256 = "11jamdfn5s19a0yvl012q1xvdk1grkp4rkrn819imqrvdplqkn1y";
   };
 
   buildInputs = [ocaml findlib ncurses libiconv];
