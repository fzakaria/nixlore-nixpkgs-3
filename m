From: "Ruben Maher" <ruben@maher.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocaml-modules/dtoa: disable hardening (strictoverflow) on darwin
Date: Fri, 05 Jan 2018 00:42:41 +0000
Message-ID: <33443.patch.3bd50940faff@nixpkgs.nixlore.dev>
In-Reply-To: <33443@nixpkgs.nixlore.dev>
References: <33443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33443/commits/3bd50940faff655ff3d03c26bb97a8af7b1e7d0e
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents a compile-time error on macOS:

clang-4.0: error: argument unused during compilation: '-fno-strict-overflow'
  [-Werror,-Wunused-command-line-argument]
---
 pkgs/development/ocaml-modules/dtoa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/dtoa/default.nix b/pkgs/development/ocaml-modules/dtoa/default.nix
index 47d761894d50..7c7a73d24794 100644
--- a/pkgs/development/ocaml-modules/dtoa/default.nix
+++ b/pkgs/development/ocaml-modules/dtoa/default.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
 
   createFindLibDestdir = true;
 
+  hardeningDisable = stdenv.lib.optional stdenv.isDarwin "strictoverflow";
+
   meta = with stdenv.lib; {
     homepage = https://github.com/flowtype/ocaml-dtoa;
     description = "Converts OCaml floats into strings (doubles to ascii, \"d to a\"), using the efficient Grisu3 algorithm.";
