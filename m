From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gwrap: set version in mkDerivation
Date: Wed, 27 Sep 2017 10:33:22 +0000
Message-ID: <29836.patch.5506575f2d74@nixpkgs.nixlore.dev>
In-Reply-To: <29836@nixpkgs.nixlore.dev>
References: <29836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29836/commits/5506575f2d7451488914fcd95afde5350ff50d60
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/g-wrap/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/guile/g-wrap/default.nix b/pkgs/development/tools/guile/g-wrap/default.nix
index 7839f9e48a28..7c8653a82bea 100644
--- a/pkgs/development/tools/guile/g-wrap/default.nix
+++ b/pkgs/development/tools/guile/g-wrap/default.nix
@@ -1,11 +1,9 @@
 { fetchurl, stdenv, guile, guile-lib, libffi, pkgconfig, glib }:
 
-let
+stdenv.mkDerivation rec {
   name = "${pname}-${version}";
   pname = "g-wrap";
   version = "1.9.15";
-in stdenv.mkDerivation {
-  inherit name;
 
   src = fetchurl {
     url = "mirror://savannah/${pname}/${name}.tar.gz";
