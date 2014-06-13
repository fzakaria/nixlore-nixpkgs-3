From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] Make x11 optionnal for ocaml
Date: Fri, 13 Jun 2014 15:57:23 +0000
Message-ID: <2930.patch.c59819311c6e@nixpkgs.nixlore.dev>
In-Reply-To: <2930@nixpkgs.nixlore.dev>
References: <2930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2930/commits/c59819311c6e15d6c807fcfb294e9b3600a79407
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/4.01.0.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/4.01.0.nix b/pkgs/development/compilers/ocaml/4.01.0.nix
index 48966fc2866f..0f8ed7deaa4b 100644
--- a/pkgs/development/compilers/ocaml/4.01.0.nix
+++ b/pkgs/development/compilers/ocaml/4.01.0.nix
@@ -1,9 +1,12 @@
-{ stdenv, fetchurl, ncurses, buildEnv, libX11, xproto }:
+{ stdenv, fetchurl, ncurses, buildEnv, libX11, xproto,
+  useX11 ? (!stdenv.isArm && !stdenv.isMips) }:
 
 let
-   useX11 = !stdenv.isArm && !stdenv.isMips;
    useNativeCompilers = !stdenv.isMips;
    inherit (stdenv.lib) optionals optionalString;
+   x11Ok = if useX11 && (!stdenv.isArm && !stdenv.isMips)
+           then throw "x11 not available in ocaml with arm or mips arch"
+           else true;
 in
 
 stdenv.mkDerivation rec {
