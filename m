From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pafy: fetchurl -> fetchPypi
Date: Wed, 20 Sep 2017 09:38:40 +0000
Message-ID: <29588.patch.14565bc1db54@nixpkgs.nixlore.dev>
In-Reply-To: <29588@nixpkgs.nixlore.dev>
References: <29588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29588/commits/14565bc1db54002539f35fb15b55b9e677a29069
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pafy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pafy/default.nix b/pkgs/development/python-modules/pafy/default.nix
index 927182991809..77ed1d6c4c0a 100644
--- a/pkgs/development/python-modules/pafy/default.nix
+++ b/pkgs/development/python-modules/pafy/default.nix
@@ -1,11 +1,11 @@
-{ lib, buildPythonPackage, youtube-dl, fetchurl }:
+{ lib, buildPythonPackage, youtube-dl, fetchPypi }:
 buildPythonPackage rec {
   name = "${pname}-${version}";
   pname = "pafy";
   version = "0.5.3.1";
 
-  src = fetchurl {
-    url = "mirror://pypi/p/pafy/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "1a7dxi95m1043rxx1r5x3ngb66nwlq6aqcasyqqjzmmmjps4zrim";
   };
 
