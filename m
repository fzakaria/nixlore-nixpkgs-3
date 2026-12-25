From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/37] python3Packages.paypal-checkout-serversdk: fix version metadata
Date: Fri, 25 Dec 2026 15:54:49 +0000
Message-ID: <607269.patch.e4aa491ced3f@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/e4aa491ced3fcf045ee9461f3673b774cd389713
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../paypal-checkout-serversdk/default.nix            | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix b/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
index d8709d0478a7..def52e1b4ddc 100644
--- a/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
+++ b/pkgs/development/python-modules/paypal-checkout-serversdk/default.nix
@@ -3,6 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # propagates
   paypalhttp,
 
@@ -14,7 +17,7 @@
 buildPythonPackage rec {
   pname = "paypal-checkout-serversdk";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paypal";
@@ -26,9 +29,14 @@ buildPythonPackage rec {
   postPatch = ''
     # outdated python2 samples
     rm -rf sample
+
+    substituteInPlace setup.py \
+      --replace-fail "1.0.0" "${version}"
   '';
 
-  propagatedBuildInputs = [ paypalhttp ];
+  build-system = [ setuptools ];
+
+  dependencies = [ paypalhttp ];
 
   nativeCheckInputs = [
     pytestCheckHook
