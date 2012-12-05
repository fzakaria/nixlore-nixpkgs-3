From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/47] Revert "#185 Fix pycurl"
Date: Wed, 05 Dec 2012 10:59:42 +0000
Message-ID: <206.patch.ac89a3de46d1@nixpkgs.nixlore.dev>
In-Reply-To: <206@nixpkgs.nixlore.dev>
References: <206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206/commits/ac89a3de46d1d66d437bb975e259b51b301b0821
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 671bf5b4d706b95db4059abe19ac99178326830e.

We need to support preConfigure.
---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa41bb54d66f..22fc3ac5b69c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1852,11 +1852,12 @@ let pythonPackages = python.modules // rec {
 
     doCheck = false;
 
-    installCommand = ''
-       substituteInPlace setup.py --replace '--static-libs' '--libs'
-       python setup.py install --prefix=$out
+    preConfigure = ''
+      substituteInPlace setup.py --replace '--static-libs' '--libs'
     '';
 
+    installCommand = "python setup.py install --prefix=$out";
+
     meta = {
       homepage = http://pycurl.sourceforge.net/;
       description = "Python wrapper for libcurl";
