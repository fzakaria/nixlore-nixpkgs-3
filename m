From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Switch to buildOcaml infrastructure
Date: Wed, 10 Jun 2015 15:49:28 +0000
Message-ID: <8271.patch.e7a5de3cf31e@nixpkgs.nixlore.dev>
In-Reply-To: <8271@nixpkgs.nixlore.dev>
References: <8271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8271/commits/e7a5de3cf31e9c4f2a77ef965ddc3b6070a5b318
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/bitstring/default.nix           | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
index 4b8188d28394..5d3788b077f6 100644
--- a/pkgs/development/ocaml-modules/bitstring/default.nix
+++ b/pkgs/development/ocaml-modules/bitstring/default.nix
@@ -1,11 +1,8 @@
-{stdenv, fetchurl, ocaml, findlib, camlp4, time}:
+{stdenv, fetchurl, buildOcaml, time}:
 
-let
-  version = "2.0.4";
-in 
- 
-stdenv.mkDerivation {
-  name = "ocaml-bitstring-${version}"; 
+buildOcaml rec {
+  name = "bitstring-${version}";
+  version = "2.0.4"; 
   src = fetchurl {
     url = "http://bitstring.googlecode.com/files/ocaml-bitstring-${version}.tar.gz";
     sha256 = "0mapzn2ls5qcrzjm1az50lqjj76ldkmz4fbv2phc9w6smab50qy5";
@@ -13,14 +10,14 @@ stdenv.mkDerivation {
 
   patches = [ ./camlp4.patch ];
 
-  buildInputs = [ocaml findlib camlp4 time];
+  buildInputs = [time];
 
   createFindlibDestdir = true;
+  hasSharedObjects = true;
 
   meta = with stdenv.lib; {
     description = "The ocaml-bitstring project adds Erlang-style bitstrings and matching over bitstrings as a syntax extension and library for OCaml.";
     homepage = http://code.google.com/p/bitstring/;
     license = licenses.lgpl21Plus;
-    platforms = ocaml.meta.platforms;
   };
 }
