From: "Thomas Kerber" <t.kerber@ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunity: do not use alias in dependencies
Date: Tue, 07 Aug 2018 14:46:38 +0000
Message-ID: <44617.patch.280f737953fb@nixpkgs.nixlore.dev>
In-Reply-To: <44617@nixpkgs.nixlore.dev>
References: <44617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44617/commits/280f737953fbc3603bcc8485382e42902f9ebcaf
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes broken nixpkgs.tarball hydra build.
See #44299
---
 pkgs/development/libraries/libunity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libunity/default.nix b/pkgs/development/libraries/libunity/default.nix
index 3d3764e9258b..f9f0b2b65551 100644
--- a/pkgs/development/libraries/libunity/default.nix
+++ b/pkgs/development/libraries/libunity/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, automake, autoconf, libtool
-, glib, vala, dee, gobjectIntrospection, libdbusmenu-glib
+, glib, vala, dee, gobjectIntrospection, libdbusmenu
 , gtk3, intltool, gnome-common, python3, icu }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     gtk3
   ];
 
-  propagatedBuildInputs = [ dee libdbusmenu-glib ];
+  propagatedBuildInputs = [ dee libdbusmenu ];
 
   preConfigure = "NOCONFIGURE=1 ./autogen.sh";
 
