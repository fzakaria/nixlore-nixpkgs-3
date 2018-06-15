From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aliases: add old aliases Nixpkgs version
Date: Fri, 15 Jun 2018 03:12:33 +0000
Message-ID: <42061.patch.1bf3208b98ac@nixpkgs.nixlore.dev>
In-Reply-To: <42061@nixpkgs.nixlore.dev>
References: <42061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42061/commits/1bf3208b98ac5a9cc35aa844351f2f9d9d809208
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is adapted from my post:  https://matthewbauer.us/blog/channel-changing.html.

I am still undecided whether this is a good idea but I definitely
think it’s cool. This adds some top-level attributes for old releases
of NixOS/Nixpkgs. With them you can combine old versions of stuff in
one package, fairly easily:

{ pkgs }:
pkgs.impala.stdenv.mkDerivation {
  name = "hello";
  src = pkgs.impala.fetchurl { ... };
  buildInput = [ pkgs.gorilla.firefox
                 pkgs.emu.libedit ];
}
---
 pkgs/top-level/aliases.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f310fd156c33..a1deb42ef42e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -349,4 +349,16 @@ mapAliases (rec {
   ocaml_4_02   = ocamlPackages_4_02.ocaml;
   ocaml_4_03   = ocamlPackages_4_03.ocaml;
   ocaml        = ocamlPackages.ocaml;
-}))
+}) // # Old versions of Nixpkgs for convenience
+  self.lib.mapAttrs (n: v: import (builtins.fetchTarball
+      "https://nixos.org/channels/nixos-${v}/nixexprs.tar.xz") {}) {
+    aardvark    = "13.10";
+    baboon      = "14.04";
+    caterpillar = "14.12";
+    dingo       = "15.09";
+    emu         = "16.03";
+    flounder    = "16.09";
+    gorilla     = "17.03";
+    hummingbird = "17.09";
+    impala      = "18.03";
+})
