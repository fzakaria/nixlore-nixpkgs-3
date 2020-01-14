From: "Damien Bihel" <dbihel@accedian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ber_metaocaml: fix install order.
Date: Tue, 14 Jan 2020 14:28:06 +0000
Message-ID: <77678.patch.3c9227c056ac@nixpkgs.nixlore.dev>
In-Reply-To: <77678@nixpkgs.nixlore.dev>
References: <77678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77678/commits/3c9227c056ac14c716b742354805dfa8296d27c5
X-GitHub-Login: darlentar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, all standard modules with compiler-libs are not included (
eg. Optcompile).

closes #77680
---
 pkgs/development/compilers/ocaml/ber-metaocaml.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ocaml/ber-metaocaml.nix b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
index fb507b9836ad..bbaee3584902 100644
--- a/pkgs/development/compilers/ocaml/ber-metaocaml.nix
+++ b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
@@ -50,10 +50,10 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     make world
-    make -i install
 
     make bootstrap
     make opt.opt
+    make -i install
     make installopt
     mkdir -p $out/include
     ln -sv $out/lib/ocaml/caml $out/include/caml
