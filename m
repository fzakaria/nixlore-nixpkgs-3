From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/37] python3Packages.paypalhttp: fix version metadata
Date: Fri, 25 Dec 2026 15:54:48 +0000
Message-ID: <607269.patch.3161b60bf892@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/3161b60bf892ef2b13df039506c0e05a425fee5c
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paypalhttp/default.nix         | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/paypalhttp/default.nix b/pkgs/development/python-modules/paypalhttp/default.nix
index 362eff693d03..8458af0aaabb 100644
--- a/pkgs/development/python-modules/paypalhttp/default.nix
+++ b/pkgs/development/python-modules/paypalhttp/default.nix
@@ -4,7 +4,10 @@
   fetchFromGitHub,
   fetchpatch2,
 
-  # propagates
+  # build-system
+  setuptools,
+
+  # dependencies
   pyopenssl,
   requests,
   six,
@@ -17,7 +20,7 @@
 buildPythonPackage rec {
   pname = "paypalhttp";
   version = "1.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paypal";
@@ -34,12 +37,18 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [
+    setuptools
+  ];
+
   postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "1.0.1" "${version}"
     substituteInPlace tests/http_response_test.py \
       --replace-fail assertEquals assertEqual
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     six
     pyopenssl
