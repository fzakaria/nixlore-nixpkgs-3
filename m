From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] pythonPackages.pycollada: 0.4.1 -> 0.5
Date: Sun, 29 Oct 2017 15:14:18 +0000
Message-ID: <30932.patch.5065f0f258b4@nixpkgs.nixlore.dev>
In-Reply-To: <30932@nixpkgs.nixlore.dev>
References: <30932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30932/commits/5065f0f258b4d91a2a05bfbb7695f499e5f76de8
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fetchurl -> fetchPypi
---
 .../development/python-modules/pycollada/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pycollada/default.nix b/pkgs/development/python-modules/pycollada/default.nix
index fec32b86aaf3..948d9741bd8b 100644
--- a/pkgs/development/python-modules/pycollada/default.nix
+++ b/pkgs/development/python-modules/pycollada/default.nix
@@ -1,11 +1,13 @@
-{ stdenv, fetchurl, buildPythonPackage, numpy, isPy3k, dateutil, dateutil_1_5 }:
+{ stdenv, fetchPypi, buildPythonPackage, numpy, isPy3k, dateutil, dateutil_1_5 }:
 
 buildPythonPackage rec {
-  name = "pycollada-0.4.1";
+  pname = "pycollada";
+  version = "0.5";
+  name = "${pname}-${version}";
 
-  src = fetchurl {
-    url = "mirror://pypi/p/pycollada/${name}.tar.gz";
-    sha256 = "0i50lh98550pwr95zgzrgiqzsspm09wl52xlv83y5nrsz4mblylv";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1g96maw2c25l4i3ks51784h33zf7s18vrn6iyz4ca34iy4sl7yq9";
   };
 
   buildInputs = [ numpy ] ++ (if isPy3k then [dateutil] else [dateutil_1_5]);
