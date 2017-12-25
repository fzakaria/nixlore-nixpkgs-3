From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! fixup! pythonPackages.milksnake: init at 0.1.1
Date: Mon, 25 Dec 2017 14:23:03 +0000
Message-ID: <33052.patch.c94265c4edcf@nixpkgs.nixlore.dev>
In-Reply-To: <33052@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052/commits/c94265c4edcfd7673e367d44d9d72f1b33857914
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/milksnake/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/milksnake/default.nix b/pkgs/development/python-modules/milksnake/default.nix
index d3290bfba180..b7288ea98d73 100644
--- a/pkgs/development/python-modules/milksnake/default.nix
+++ b/pkgs/development/python-modules/milksnake/default.nix
@@ -1,11 +1,13 @@
-{ lib, buildPythonPackage, fetchurl, cffi }:
+{ lib, buildPythonPackage, fetchPypi, cffi }:
 
 buildPythonPackage rec {
   pname = "milksnake";
   version = "0.1.1";
 
-  src = fetchurl {
-    url = "https://pypi.python.org/packages/04/12/358c2c7a27f06a71d69e44a4b7f62411524c25e6c7284b5a0f757a9ba068/milksnake-0.1.1.zip";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
     sha256 = "12bdyc2kjqpiq8wrbsk7ymcq2xdakri3bsvaqgsyzj33wyzbcwzy";
   };
 
@@ -17,5 +19,6 @@ buildPythonPackage rec {
     description = "A python library that extends setuptools for binary extensions.";
     homepage = https://pypi.python.org/pypi/milksnake/;
     license = licenses.apl;
+    maintainers = with maintainers; [ matthiasbeyer ];
   };
 }
