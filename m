From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <goibhniu@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/47] #185 Fix pycurl
Date: Wed, 05 Dec 2012 10:59:41 +0000
Message-ID: <206.patch.671bf5b4d706@nixpkgs.nixlore.dev>
In-Reply-To: <206@nixpkgs.nixlore.dev>
References: <206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206/commits/671bf5b4d706b95db4059abe19ac99178326830e
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving the preConfigure command into the installCommand 'fixes' pycurl.
---
 pkgs/top-level/python-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22fc3ac5b69c..aa41bb54d66f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1852,12 +1852,11 @@ let pythonPackages = python.modules // rec {
 
     doCheck = false;
 
-    preConfigure = ''
-      substituteInPlace setup.py --replace '--static-libs' '--libs'
+    installCommand = ''
+       substituteInPlace setup.py --replace '--static-libs' '--libs'
+       python setup.py install --prefix=$out
     '';
 
-    installCommand = "python setup.py install --prefix=$out";
-
     meta = {
       homepage = http://pycurl.sourceforge.net/;
       description = "Python wrapper for libcurl";
