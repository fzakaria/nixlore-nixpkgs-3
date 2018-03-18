From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Sun, 18 Mar 2018 09:35:13 +0000
Message-ID: <35056.c373984387@nixpkgs.nixlore.dev>
In-Reply-To: <35056@nixpkgs.nixlore.dev>
References: <35056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35056#issuecomment-373984387
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To enable the tests:
```diff
diff --git a/pkgs/development/python-modules/requests-unixsocket/default.nix b/pkgs/development/python-modules/requests-unixsocket/default.nix
index 08e7c9537da..d67e8881110 100644
--- a/pkgs/development/python-modules/requests-unixsocket/default.nix
+++ b/pkgs/development/python-modules/requests-unixsocket/default.nix
@@ -1,4 +1,6 @@
-{ lib, buildPythonPackage, fetchPypi, pbr, requests }:
+{ lib, buildPythonPackage, fetchPypi
+, pbr, requests
+, pytest, pytestpep8, waitress }:
 
 buildPythonPackage rec {
   pname = "requests-unixsocket";
@@ -12,9 +14,11 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pbr ];
   propagatedBuildInputs = [ requests ];
 
-  # has unpackaged test dependency pytest-capturelog, should be
-  # ported to use the now-upstream pytest log capture functionality
-  doCheck = false;
+  checkInputs = [ pytest pytestpep8 waitress ];
+
+  checkPhase = ''
+    py.test
+  '';
 
   meta = with lib; {
     description = "Use requests to talk HTTP via a UNIX domain socket";
```
