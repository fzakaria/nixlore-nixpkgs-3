From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pythonPackages.d2to1: 0.2.11 -> 0.2.12
Date: Tue, 27 Feb 2018 11:49:57 +0000
Message-ID: <35842.patch.1aa8e259c701@nixpkgs.nixlore.dev>
In-Reply-To: <35842@nixpkgs.nixlore.dev>
References: <35842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35842/commits/1aa8e259c70133ed7f61067bd50e05a29fc16916
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/d2to1/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/d2to1/default.nix b/pkgs/development/python-modules/d2to1/default.nix
index c6013050e69d..195b20c27e4f 100644
--- a/pkgs/development/python-modules/d2to1/default.nix
+++ b/pkgs/development/python-modules/d2to1/default.nix
@@ -1,17 +1,19 @@
 { buildPythonPackage
 , lib
-, fetchPypi
+, fetchFromGitHub
 , nose
 }:
 buildPythonPackage rec {
   pname = "d2to1";
-  version = "0.2.11";
+  version = "0.2.12";
 
   checkInputs = [ nose ];
 
-  src = fetchPypi {
-    inherit version pname;
-    sha256 = "1a5z367b7dpd6dgi0w8pymb68aj2pblk8w04l2c8hibhj8dpl2b4";
+  src = fetchFromGitHub {
+    owner = "embray";
+    repo = pname;
+    rev = version;
+    sha256 = "1q04ab8vjvx7fmq9ckkl8r9hlwwbqiyjbzaa4v1mv5zicfssxwsi";
   };
 
   meta = with lib;{
