From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] enzyme: use fetchPypi
Date: Thu, 18 May 2017 08:56:24 +0000
Message-ID: <25883.patch.689f0ce37239@nixpkgs.nixlore.dev>
In-Reply-To: <25883@nixpkgs.nixlore.dev>
References: <25883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25883/commits/689f0ce372399a1a29e5fd4505d46ee398a26a23
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/enzyme/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/enzyme/default.nix b/pkgs/development/python-modules/enzyme/default.nix
index 57894add982c..60c92fe76fb2 100644
--- a/pkgs/development/python-modules/enzyme/default.nix
+++ b/pkgs/development/python-modules/enzyme/default.nix
@@ -1,14 +1,15 @@
-{ stdenv, fetchurl, buildPythonPackage }:
+{ stdenv, fetchPypi, buildPythonPackage }:
 
 buildPythonPackage rec {
-  name = "enzyme-${version}";
+  name = "${pname}-${version}";
+  pname = "enzyme";
   version = "0.4.1";
 
   # Tests rely on files obtained over the network
   doCheck = false;
 
-  src = fetchurl {
-    url = "mirror://pypi/e/enzyme/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "1fv2kh2v4lwj0hhrhj9pib1pdjh01yr4xgyljhx11l94gjlpy5pj";
   };
 
