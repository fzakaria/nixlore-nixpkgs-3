From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] pythonPackages.pycups: fix on Darwin
Date: Sun, 08 Apr 2018 01:04:34 +0000
Message-ID: <38586.patch.385b2cf699b6@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/385b2cf699b6ea50b229ec354a08c1337e924a85
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5e1dfe3e2836350bcf776c500387cb25fe87e04)
---
 pkgs/development/python-modules/pycups/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycups/default.nix b/pkgs/development/python-modules/pycups/default.nix
index c9dce5597017..28dff352e389 100644
--- a/pkgs/development/python-modules/pycups/default.nix
+++ b/pkgs/development/python-modules/pycups/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchurl, cups }:
+{ stdenv, lib, buildPythonPackage, fetchurl, cups, libiconv }:
 
 buildPythonPackage rec {
   pname = "pycups";
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "c381be011889ca6f728598578c89c8ac9f7ab1e95b614474df9f2fa831ae5335";
   };
 
-  buildInputs = [ cups ];
+  buildInputs = [ cups ] ++ lib.optional stdenv.isDarwin libiconv;
 
   # Wants to connect to CUPS
   doCheck = false;
