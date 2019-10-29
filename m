From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ! fixup
Date: Tue, 29 Oct 2019 16:41:14 +0000
Message-ID: <72261.patch.4932be491c06@nixpkgs.nixlore.dev>
In-Reply-To: <72261@nixpkgs.nixlore.dev>
References: <72261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72261/commits/4932be491c06a7cbf63848862541123e371f6ad5
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonApplication shouldn't set meta.platforms unless really needed
---
 pkgs/applications/misc/cherrytree/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/cherrytree/default.nix b/pkgs/applications/misc/cherrytree/default.nix
index b68fe841fdfe..d760cee6374d 100644
--- a/pkgs/applications/misc/cherrytree/default.nix
+++ b/pkgs/applications/misc/cherrytree/default.nix
@@ -1,6 +1,5 @@
-{ stdenv, fetchurl, pythonPackages, gettext }:
+{ lib, fetchurl, pythonPackages, gettext }:
 
-with stdenv.lib;
 pythonPackages.buildPythonApplication rec {
   pname = "cherrytree";
   version = "0.38.9";
@@ -18,7 +17,7 @@ pythonPackages.buildPythonApplication rec {
 
   doCheck = false;
 
-  meta = {
+  meta = with lib; {
     description = "An hierarchical note taking application";
     longDescription = ''
       Cherrytree is an hierarchical note taking application,
@@ -32,7 +31,6 @@ pythonPackages.buildPythonApplication rec {
     '';
     homepage = "http://www.giuspen.com/cherrytree";
     license = licenses.gpl3;
-    platforms = platforms.linux;
     maintainers = with maintainers; [ AndersonTorres ];
   };
 }
