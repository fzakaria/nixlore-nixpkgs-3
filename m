From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] utop: 1.17 -> 1.19.2
Date: Mon, 06 Jun 2016 17:15:18 +0000
Message-ID: <16025.patch.64674d24c38a@nixpkgs.nixlore.dev>
In-Reply-To: <16025@nixpkgs.nixlore.dev>
References: <16025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16025/commits/64674d24c38a4518d1a22cf81d79751bed158ac9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/utop/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/ocaml/utop/default.nix b/pkgs/development/tools/ocaml/utop/default.nix
index b5de65b7c10f..45888924a2ef 100644
--- a/pkgs/development/tools/ocaml/utop/default.nix
+++ b/pkgs/development/tools/ocaml/utop/default.nix
@@ -1,23 +1,24 @@
 {stdenv, fetchurl, ocaml, findlib, lambdaTerm, ocaml_lwt, makeWrapper,
- ocaml_react, camomile, zed, cppo, camlp4
+ ocaml_react, camomile, zed, cppo, camlp4, ppx_tools
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.17";
+  version = "1.19.2";
   name = "utop-${version}";
 
   src = fetchurl {
     url = "https://github.com/diml/utop/archive/${version}.tar.gz";
-    sha256 = "0l9lz2nypl2ls3kqzmp738m02yvscabhsfpj70ckp0p98pimnnfd";
+    sha256 = "0hxybkqmrh0sz1yyyrgzdmxp46gda4vk22pv07s0qpfg2dpv56jh";
   };
 
-  buildInputs = [ ocaml findlib makeWrapper cppo camlp4 ];
+  buildInputs = [ ocaml findlib makeWrapper cppo camlp4 ppx_tools ];
 
   propagatedBuildInputs = [ lambdaTerm ocaml_lwt ];
 
   createFindlibDestdir = true;
 
-  configureFlags = "--enable-camlp4";
+  configureFlags = [ "--enable-camlp4" ]
+  ++ stdenv.lib.optional (ppx_tools != null) "--enable-interact";
 
   buildPhase = ''
     make
