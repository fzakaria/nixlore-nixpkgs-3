From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] reason: fix compilation with newer menhir
Date: Fri, 24 Aug 2018 10:09:33 +0000
Message-ID: <45566.patch.a1581034bce2@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566/commits/a1581034bce25f9cb23d88692cb7b79747f7bac7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/reason/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
index 42969a5253ed..59b595fe5abe 100644
--- a/pkgs/development/compilers/reason/default.nix
+++ b/pkgs/development/compilers/reason/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, makeWrapper, buildOcaml, fetchFromGitHub,
+{ stdenv, makeWrapper, buildOcaml, fetchFromGitHub, fetchpatch,
   ocaml, opam, jbuilder, menhir, merlin_extend, ppx_tools_versioned, utop }:
 
 buildOcaml rec {
@@ -12,6 +12,13 @@ buildOcaml rec {
     sha256 = "1x0dbacgq9pa36zgzwrc0gm14wbb6v27y9bf7wcwk55a1ck0am18";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/facebook/reason/commit/e02f9bfb73f9cbbc00f0fa6215b107c6f70a22c2.patch";
+      sha256 = "18slimrsp79fgz2dbfx3sls70ybyj37b99fgykx3chc66i4yd53f";
+    })
+  ];
+
   propagatedBuildInputs = [ menhir merlin_extend ppx_tools_versioned ];
 
   buildInputs = [ makeWrapper opam jbuilder utop menhir ];
