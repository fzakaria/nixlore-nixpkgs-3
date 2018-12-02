From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.asyncio: refactor disable for anything but 34
Date: Sun, 02 Dec 2018 13:28:04 +0000
Message-ID: <51388.patch.b2ae75a6c219@nixpkgs.nixlore.dev>
In-Reply-To: <51388@nixpkgs.nixlore.dev>
References: <51388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51388/commits/b2ae75a6c21968fb87066b69154a7a729aa835c8
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncio/default.nix b/pkgs/development/python-modules/asyncio/default.nix
index 489a31b3242c..5a6dbe798148 100644
--- a/pkgs/development/python-modules/asyncio/default.nix
+++ b/pkgs/development/python-modules/asyncio/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, buildPythonPackage, fetchPypi, pythonOlder }:
+{ stdenv, buildPythonPackage, fetchPypi, isPy34 }:
 
 buildPythonPackage rec {
   pname = "asyncio";
   version = "3.4.3";
-  disabled = pythonOlder "3.3";
+  disabled = !isPy34;
 
   src = fetchPypi {
     inherit pname version;
