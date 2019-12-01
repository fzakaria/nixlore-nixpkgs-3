From: "mtrsk" <marcos.schonfinkel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.responses: 0.10.6 -> 0.10.7
Date: Sun, 01 Dec 2019 19:05:59 +0000
Message-ID: <74799.patch.efe7ed31b574@nixpkgs.nixlore.dev>
In-Reply-To: <74799@nixpkgs.nixlore.dev>
References: <74799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74799/commits/efe7ed31b5745e5b7ee665d1e3f5a9f2784670d0
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/responses/default.nix      | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
index d154499c03bf..9b2f62981ccd 100644
--- a/pkgs/development/python-modules/responses/default.nix
+++ b/pkgs/development/python-modules/responses/default.nix
@@ -1,16 +1,33 @@
-{ buildPythonPackage, fetchPypi
-, cookies, mock, requests, six }:
+{ buildPythonPackage
+, fetchPypi
+, lib
+, cookies
+, mock
+, requests
+, six
+, flake8
+, pytest
+, pytestcov
+, pytest-localserver
+}:
 
 buildPythonPackage rec {
   pname = "responses";
-  version = "0.10.6";
+  version = "0.10.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "502d9c0c8008439cfcdef7e251f507fcfdd503b56e8c0c87c3c3e3393953f790";
+    sha256 = "0fv28b89bhpba3kyfhay8284dw0yapafs178qxmi1ilzl53fbm26";
   };
 
+  nativeBuildInputs = [ flake8 pytest pytestcov pytest-localserver ];
   propagatedBuildInputs = [ cookies mock requests six ];
 
-  doCheck = false;
+  meta = with lib; {
+    description = "A utility library for mocking out the requests Python library";
+    homepage = "https://github.com/getsentry/responses";
+    license = licenses.apsl20;
+    maintainers = with maintainers; [ mtrsk ];
+    platforms = platforms.linux;
+  };
 }
