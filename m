From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.entrypoints: fix python2 build
Date: Tue, 30 Oct 2018 13:14:40 +0000
Message-ID: <49458.patch.d488ded1e072@nixpkgs.nixlore.dev>
In-Reply-To: <49458@nixpkgs.nixlore.dev>
References: <49458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49458/commits/d488ded1e072feb2f3e422265431a2bad8c3daf9
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent pytest upgrade in bea4b361a0e3a21b1e9a69d56f1ebd16fb38a296
broke the test suite.
---
 .../development/python-modules/entrypoints/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/entrypoints/default.nix b/pkgs/development/python-modules/entrypoints/default.nix
index 9ee0810571ad..16243385125b 100644
--- a/pkgs/development/python-modules/entrypoints/default.nix
+++ b/pkgs/development/python-modules/entrypoints/default.nix
@@ -4,6 +4,7 @@
 , configparser
 , pytest
 , isPy3k
+, isPy27
 }:
 
 buildPythonPackage rec {
@@ -19,8 +20,15 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = lib.optional (!isPy3k) configparser;
 
+  # On python2 with pytest 3.9.2 (not with pytest 3.7.4) the test_bad
+  # test fails. It tests that a warning (exectly one) is thrown on a "bad"
+  # path. The pytest upgrade added some warning, resulting in two warnings
+  # being thrown.
+  # upstream: https://github.com/takluyver/entrypoints/issues/23
+  pyTestArgs = if isPy27 then "-k 'not test_bad'" else "";
+
   checkPhase = ''
-    py.test tests
+    py.test ${pyTestArgs} tests
   '';
 
   meta = {
