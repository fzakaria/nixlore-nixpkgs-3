From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] pythonPackages.tunigo: move expression
Date: Sun, 08 Apr 2018 01:04:25 +0000
Message-ID: <38586.patch.8f781b687de4@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/8f781b687de44fd79a286c6c4a8ab43d968cf6ee
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf5b06f9ce56b93cf0be6e21070a5d6618ad44e4)
---
 pkgs/development/python-modules/tunigo/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tunigo/default.nix b/pkgs/development/python-modules/tunigo/default.nix
index 767bb21f0fd4..14c7e101c0bb 100644
--- a/pkgs/development/python-modules/tunigo/default.nix
+++ b/pkgs/development/python-modules/tunigo/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, requests, mock, responses, pytest }:
+{ lib, buildPythonPackage, fetchFromGitHub, requests, mock, nose }:
 
 buildPythonPackage rec {
   pname = "tunigo";
@@ -13,11 +13,7 @@ buildPythonPackage rec {
     sha256 = "07q9girrjjffzkn8xj4l3ynf9m4psi809zf6f81f54jdb330p2fs";
   };
 
-  checkInputs = [ mock responses pytest ];
-
-  checkPhase = ''
-    py.test
-  '';
+  checkInputs = [ mock nose ];
 
   meta = with lib; {
     description = "Python API for the browse feature of Spotify";
