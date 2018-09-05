From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.pkgs.tflearn: modernize
Date: Wed, 05 Sep 2018 15:10:56 +0000
Message-ID: <46102.patch.f95b0d49772d@nixpkgs.nixlore.dev>
In-Reply-To: <46102@nixpkgs.nixlore.dev>
References: <46102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46102/commits/f95b0d49772d533722c05019961899751bf4f2c6
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tflearn/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tflearn/default.nix b/pkgs/development/python-modules/tflearn/default.nix
index 74f457e447c9..341c1da56801 100644
--- a/pkgs/development/python-modules/tflearn/default.nix
+++ b/pkgs/development/python-modules/tflearn/default.nix
@@ -1,12 +1,12 @@
-{ lib, buildPythonPackage, fetchurl, pytest, scipy, h5py,
-pillow, tensorflow }:
+{ lib, fetchPypi, buildPythonPackage, fetchurl, pytest, scipy, h5py
+, pillow, tensorflow }:
 
 buildPythonPackage rec {
+  pname = "tflearn";
   version = "0.3.2";
-  name = "tflearn-${version}";
 
-  src = fetchurl {
-    url = "mirror://pypi/t/tflearn/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "034lvbslcivyj64r4w6xmr90ckmyxmrnkka9kal50x4175h02n1z";
   };
 
