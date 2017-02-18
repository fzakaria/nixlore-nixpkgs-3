From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ocaml-cohttp: 0.19.3 -> 0.21.0
Date: Sat, 18 Feb 2017 22:01:42 +0000
Message-ID: <22967.patch.cb41129e976e@nixpkgs.nixlore.dev>
In-Reply-To: <22967@nixpkgs.nixlore.dev>
References: <22967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22967/commits/cb41129e976ee5d187616ce45db5042b93bb7eb8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cohttp/default.nix          | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/default.nix b/pkgs/development/ocaml-modules/cohttp/default.nix
index 5a22e37d8213..ee9abdf9cd2b 100644
--- a/pkgs/development/ocaml-modules/cohttp/default.nix
+++ b/pkgs/development/ocaml-modules/cohttp/default.nix
@@ -1,25 +1,28 @@
-{ stdenv, buildOcaml, fetchurl, ocaml, cmdliner, re, uri, fieldslib_p4
-, sexplib_p4, conduit , stringext, base64, magic-mime, ounit, alcotest
+{ stdenv, buildOcaml, fetchurl, ocaml, findlib, cmdliner, re, uri, fieldslib
+, sexplib, conduit, stringext, base64, magic-mime, ounit, alcotest
 , asyncSupport ? stdenv.lib.versionAtLeast ocaml.version "4.02"
-, lwt ? null, async_p4 ? null, async_ssl_p4 ? null
+, lwt ? null, async ? null, async_ssl ? null
 }:
 
 buildOcaml rec {
   name = "cohttp";
-  version = "0.19.3";
+  version = "0.21.0";
 
   minimumSupportedOcamlVersion = "4.01";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-cohttp/archive/v${version}.tar.gz";
-    sha256 = "1nrzpd4h52c1hnzcgsz462676saj9zss708ng001h54dglk8i1iv";
+    sha256 = "09n45x5z2zb2f6nqa03fk056dbbvc5z5hk4yjk435ks7zhfbrqk5";
   };
 
-  buildInputs = [ alcotest cmdliner conduit magic-mime ounit lwt ]
-  ++ stdenv.lib.optionals asyncSupport [ async_p4 async_ssl_p4 ];
-  propagatedBuildInputs = [ re stringext uri fieldslib_p4 sexplib_p4 base64 ];
+  buildInputs = [ alcotest findlib cmdliner conduit magic-mime ounit ];
+  propagatedBuildInputs = [ re stringext uri fieldslib sexplib base64 ]
+    ++ stdenv.lib.optionals (asyncSupport && async != null && async_ssl != null) [ async async_ssl ]
+    ++ stdenv.lib.optionals (lwt != null) [ lwt ];
 
   buildFlags = "PREFIX=$(out)";
+  doCheck = true;
+  checkTarget = "test";
 
   meta = with stdenv.lib; {
     homepage = https://github.com/mirage/ocaml-cohttp;
