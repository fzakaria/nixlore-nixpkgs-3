From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] bgnet: python -> python2
Date: Sat, 11 Jan 2020 23:12:56 +0000
Message-ID: <77535.patch.f03606dbea91@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/f03606dbea9133a5639a2fe2c8fda1e8ce17a88b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/bgnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/documentation/bgnet/default.nix b/pkgs/data/documentation/bgnet/default.nix
index 7297d18df277..6b71c7ce834f 100644
--- a/pkgs/data/documentation/bgnet/default.nix
+++ b/pkgs/data/documentation/bgnet/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, python, zip, fop }:
+{ stdenv, lib, fetchurl, python2, zip, fop }:
 
 stdenv.mkDerivation {
   pname = "bgnet";
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
     sha256 = "00ggr5prc5i3w9gaaw2sadfq6haq7lmh0vdilaxx8xz9z5znxvyv";
   };
 
-  buildInputs = [ python zip fop ];
+  buildInputs = [ python2 zip fop ];
 
   preBuild = ''
     sed -i "s/#disable=1/disable=1/" bin/bgvalidate
