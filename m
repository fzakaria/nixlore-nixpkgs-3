From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.clize: fix build
Date: Mon, 24 Dec 2018 18:34:27 +0000
Message-ID: <52782.patch.260785641b0f@nixpkgs.nixlore.dev>
In-Reply-To: <52782@nixpkgs.nixlore.dev>
References: <52782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52782/commits/260785641b0f23d4eda2d60f9f5b8237210c0240
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just needed to add some deps.
---
 .../python-modules/clize/default.nix          | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index d2eac77a14bd..ef7047afe7dd 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -3,6 +3,13 @@
 , fetchPypi
 , dateutil
 , sigtools
+, six
+, attrs
+, od
+, docutils
+, repeated_test
+, unittest2
+, pygments
 }:
 
 buildPythonPackage rec {
@@ -14,8 +21,20 @@ buildPythonPackage rec {
     sha256 = "dbcfba5571dc30aaf90dc98fc279e2aab69d0f8f3665fc0394fbc10a87a2be60";
   };
 
-  buildInputs = [ dateutil ];
-  propagatedBuildInputs = [ sigtools ];
+  checkInputs = [ 
+    dateutil
+    pygments
+    repeated_test
+    unittest2
+  ];
+  
+  propagatedBuildInputs = [ 
+    attrs
+    docutils
+    od
+    sigtools
+    six
+  ];
 
   meta = with stdenv.lib; {
     description = "Command-line argument parsing for Python";
