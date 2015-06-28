From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-bitstring: debug message removal
Date: Sun, 28 Jun 2015 20:54:04 +0000
Message-ID: <8550.patch.a145a70f1a6e@nixpkgs.nixlore.dev>
In-Reply-To: <8550@nixpkgs.nixlore.dev>
References: <8550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8550/commits/a145a70f1a6e3cef05de0b700727615b600c1380
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bitstring/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
index b612ec1c0bdb..d48f93bd626e 100644
--- a/pkgs/development/ocaml-modules/bitstring/default.nix
+++ b/pkgs/development/ocaml-modules/bitstring/default.nix
@@ -17,7 +17,7 @@ buildOcaml rec {
   createFindlibDestdir = true;
   hasSharedObjects = true;
 
-  preConfigure = "./bootstrap; echo breakhash";
+  preConfigure = "./bootstrap";
 
   meta = with stdenv.lib; {
     description = "This library adds Erlang-style bitstrings and matching over bitstrings as a syntax extension and library for OCaml.";
