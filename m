From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ocaml-conduit: 0.8.3 -> 0.14.5
Date: Sat, 18 Feb 2017 22:01:41 +0000
Message-ID: <22967.patch.c462aadd4ba1@nixpkgs.nixlore.dev>
In-Reply-To: <22967@nixpkgs.nixlore.dev>
References: <22967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22967/commits/c462aadd4ba1a3921eabba4b34a9b144cf698581
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/conduit/default.nix         | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/conduit/default.nix b/pkgs/development/ocaml-modules/conduit/default.nix
index afe44ea0a7f6..32367670d9d6 100644
--- a/pkgs/development/ocaml-modules/conduit/default.nix
+++ b/pkgs/development/ocaml-modules/conduit/default.nix
@@ -1,21 +1,24 @@
-{ stdenv, buildOcaml, fetchurl, ocaml, sexplib_p4, stringext, uri, cstruct, ipaddr
-, asyncSupport ? stdenv.lib.versionAtLeast ocaml.version "4.02"
-, async_p4 ? null, async_ssl_p4 ? null, lwt ? null
+{ stdenv, buildOcaml, fetchurl, ocaml, sexplib, stringext, uri, cstruct, ipaddr
+, ppx_driver, ppx_sexp_conv, ppx_optcomp, logs
+, lwt ? null, async ? null, async_ssl ? null
 }:
 
+assert stdenv.lib.versionAtLeast ocaml.version "4.02.3";
+
 buildOcaml rec {
   name = "conduit";
-  version = "0.8.3";
+  version = "0.14.5";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-conduit/archive/v${version}.tar.gz";
-    sha256 = "5cf1a46aa0254345e5143feebe6b54bdef96314e9987f44e69f24618d620faa1";
+    sha256 = "0vzqhck064v4cg3asa1db77qays5zpwwd43q5xqvnrjqq0rs7aq0";
   };
 
-  propagatedBuildInputs = [ sexplib_p4 stringext uri cstruct ipaddr ];
-  buildInputs = stdenv.lib.optional (lwt != null) lwt
-             ++ stdenv.lib.optional (asyncSupport && async_p4 != null) async_p4
-             ++ stdenv.lib.optional (asyncSupport && async_ssl_p4 != null) async_ssl_p4;
+  buildInputs = [ ppx_sexp_conv ppx_driver ppx_optcomp ];
+  propagatedBuildInputs = [ sexplib stringext uri cstruct ipaddr logs ]
+                 ++ stdenv.lib.optional (async != null) async_ssl
+                 ++ stdenv.lib.optional (async_ssl != null) async
+                 ++ stdenv.lib.optional (lwt != null) lwt;
 
   meta = with stdenv.lib; {
     homepage = https://github.com/mirage/ocaml-conduit;
