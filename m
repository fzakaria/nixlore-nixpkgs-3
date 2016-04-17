From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theano: init at 0.8.1
Date: Sun, 17 Apr 2016 21:06:57 +0000
Message-ID: <14790.patch.354006131db1@nixpkgs.nixlore.dev>
In-Reply-To: <14790@nixpkgs.nixlore.dev>
References: <14790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14790/commits/354006131db1071ba8fac123ec56bbcf850be278
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 655592315dc2..0881307cfaa8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20024,6 +20024,34 @@ in modules // {
     };
   };
 
+  theano = buildPythonPackage rec {
+    name = "Theano-0.8.1";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/T/Theano/${name}.tar.gz";
+      sha256 = "17dikk94r8bzkxg976srqlhj5c7phs9gl837iabyfdpixkbrl79g";
+    };
+
+    propagatedBuildInputs = with self; [ numpy scipy six ];
+
+    # On Python 3:
+    # `TypeError: scan() missing 1 required positional argument: 'fn'`
+    doCheck = !isPy3k;
+
+    meta = {
+      description = "Theano is a Python library that allows you to define, optimize, and evaluate mathematical expressions involving multi-dimensional arrays efficiently.";
+      longDescription = ''
+        Theano is a Python library that allows you
+        to define, optimize, and evaluate mathematical expressions
+        involving multi-dimensional arrays efficiently. It can use
+        GPUs and perform efficient symbolic
+        differentiation.
+      '';
+      homepage = "http://www.deeplearning.net/software/theano";
+      license = licenses.bsd3;
+    };
+  };
+
   tidylib = buildPythonPackage rec {
     version = "0.2.4";
     name = "pytidylib-${version}";
