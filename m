From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.mysqlclient: fix build
Date: Wed, 23 Oct 2019 20:54:15 +0000
Message-ID: <71860.patch.5149dae5d5aa@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860/commits/5149dae5d5aab5edfc033d7a5342aaa82fdb06a4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mysqlclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mysqlclient/default.nix b/pkgs/development/python-modules/mysqlclient/default.nix
index b2af7bded1c1..94fd8d0f5bf1 100644
--- a/pkgs/development/python-modules/mysqlclient/default.nix
+++ b/pkgs/development/python-modules/mysqlclient/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, libmysqlclient }:
+{ stdenv, buildPythonPackage, fetchPypi, libmysqlclient, zlib, openssl }:
 
 buildPythonPackage rec {
   pname = "mysqlclient";
@@ -9,7 +9,7 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    libmysqlclient
+    libmysqlclient zlib openssl
   ];
 
   # Tests need a MySQL database
