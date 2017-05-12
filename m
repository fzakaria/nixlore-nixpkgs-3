From: "Massimo Zaniboni" <massimo.zaniboni@dokstar.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ablog: init at 0.8.4
Date: Fri, 12 May 2017 11:05:07 +0000
Message-ID: <25732.patch.cbbb1e345164@nixpkgs.nixlore.dev>
In-Reply-To: <25732@nixpkgs.nixlore.dev>
References: <25732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25732/commits/cbbb1e345164713b88d4c206a012f598e2a7d7e9
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added also the necessary package

pythonPackages.invoke: init at 0.17.0
---
 pkgs/top-level/python-packages.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6f8c4ffc8c0..7bc1a4e79808 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -363,6 +363,28 @@ in {
 
   # packages defined here
 
+  ablog = buildPythonPackage rec {
+    pname = "ablog";
+    version = "0.8.4";
+    name = pname + "-" + version;
+
+    propagatedBuildInputs = with self; [ sphinx alabaster invoke dateutil werkzeug ];
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
+      sha256 = "1aapxswzlr920yg0k324xwdvsrdx8kydpxg8rrha1xbq62ll7fdb";
+    };
+
+    # Tests not distributed
+    doCheck = false;
+
+    meta = {
+      description = "A Sphinx extension that converts any documentation or personal website project into a full-fledged blog.";
+      license = licenses.mit;
+      homepage = http://ablog.readthedocs.org/;
+    };
+  };
+
   aafigure = buildPythonPackage rec {
     name = "aafigure-0.5";
 
@@ -5502,6 +5524,23 @@ in {
     };
   };
 
+  invoke = buildPythonPackage rec {
+    pname = "invoke";
+    version = "0.17.0";
+    name = pname + "-" + version;
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
+      sha256 = "0lgaz07x22m0a5flgc6fklx05i3fwyds0pa1gaisv9raivq064cq";
+    };
+
+    meta = {
+      description = "Pythonic task execution";
+      license = licenses.bsd2;
+      homepage = http://docs.pyinvoke.org;
+    };
+  };
+
   zict = buildPythonPackage rec {
 
     name = "zict-${version}";
