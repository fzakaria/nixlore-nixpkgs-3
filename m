From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] configparser, konfig, umemcache and pybrowserid: Disable python 3 support.
Date: Thu, 11 Dec 2014 23:07:00 +0000
Message-ID: <5301.patch.b4ab60cd5e73@nixpkgs.nixlore.dev>
In-Reply-To: <5301@nixpkgs.nixlore.dev>
References: <5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5301/commits/b4ab60cd5e738889334fd2a2880ad6c5a120c585
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b51254c1a7a2..65cb8782447b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1595,7 +1595,8 @@ let
     };
   };
 
-  configparser = buildPythonPackage rec {
+  # Backported version of the ConfigParser library of Python 3.3
+  configparser = if isPy3k then null else buildPythonPackage rec {
     name = "configparser-${version}";
     version = "3.3.0r2";
 
@@ -4988,6 +4989,11 @@ let
   konfig = buildPythonPackage rec {
     name = "konfig-${version}";
     version = "0.9";
+
+    # konfig unconditionaly depend on configparser, even if it is part of
+    # the standard library in python 3.2 or above.
+    disabled = isPy3k;
+
     src = pkgs.fetchgit {
       url = https://github.com/mozilla-services/konfig.git;
       rev = "refs/tags/${version}";
@@ -10154,6 +10160,7 @@ let
   umemcache = buildPythonPackage rec {
     name = "umemcache-${version}";
     version = "1.6.3";
+    disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/u/umemcache/${name}.zip";
@@ -11449,6 +11456,8 @@ let
   pybrowserid = buildPythonPackage rec {
     name = "PyBrowserID-${version}";
     version = "0.9.2";
+    disabled = isPy3k; # Errors in the test suite.
+
     src = pkgs.fetchgit {
       url = https://github.com/mozilla/PyBrowserID.git;
       rev = "refs/tags/${version}";
