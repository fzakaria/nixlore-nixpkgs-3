From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] pythonPackages.opt-einsum: fix build
Date: Tue, 29 Oct 2019 15:01:23 +0000
Message-ID: <72257.patch.925402e33f8f@nixpkgs.nixlore.dev>
In-Reply-To: <72257@nixpkgs.nixlore.dev>
References: <72257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72257/commits/925402e33f8f050048bcb6cd71370a6f5c4f6066
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65247333822a9b0ea6e92aabad81ad0b1bef3368)
---
 pkgs/development/python-modules/opt-einsum/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/opt-einsum/default.nix b/pkgs/development/python-modules/opt-einsum/default.nix
index c28105d4e492..11da1ba1ea57 100644
--- a/pkgs/development/python-modules/opt-einsum/default.nix
+++ b/pkgs/development/python-modules/opt-einsum/default.nix
@@ -1,4 +1,5 @@
-{ buildPythonPackage, fetchPypi, lib, numpy, pytest, pytestpep8, pytestcov }:
+{ buildPythonPackage, fetchPypi, lib, numpy, pytest_4 }:
+
 buildPythonPackage rec {
   version = "2.3.2";
   pname = "opt_einsum";
@@ -9,9 +10,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [
-    pytest
-    pytestpep8
-    pytestcov
+    pytest_4
   ];
 
   checkPhase = ''
