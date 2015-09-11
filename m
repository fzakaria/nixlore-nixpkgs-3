From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] Add pyenv
Date: Fri, 11 Sep 2015 00:36:13 +0000
Message-ID: <9784.patch.4fa68338daa1@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/4fa68338daa19e4b59365ad7922456f59d07e4b2
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python/pyenv/default.nix | 24 +++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 pkgs/top-level/python-packages.nix        | 36 +++++++++++------------
 3 files changed, 44 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python/pyenv/default.nix

diff --git a/pkgs/development/python/pyenv/default.nix b/pkgs/development/python/pyenv/default.nix
new file mode 100644
index 000000000000..94c1f96de2c3
--- /dev/null
+++ b/pkgs/development/python/pyenv/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl }:
+stdenv.mkDerivation rec {
+    name = "pyenv-${version}";
+    version = "20150901";
+
+    src = fetchurl {
+        url = "https://github.com/yyuu/pyenv/archive/v${version}.tar.gz";
+        sha256 = "1vmhk4sc8sgwbfwzypj4bbfmxk37g83a2mmzwa4n6z5li7nbik4d";
+    };
+
+    phases = "unpackPhase installPhase";
+
+    installPhase = ''
+      copy() {
+          mkdir -p $out/share/
+          cp -r $@ $out/share/
+      }
+
+      copy bin libexec completions plugins pyenv.d
+
+      mkdir -p $out/bin/
+      ln -s ../share/libexec/pyenv $out/bin/pyenv
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cf3685ed7cb..f2399f0136cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2770,6 +2770,8 @@ let
   pycangjie = callPackage ../development/python-modules/pycangjie { };
 
   pydb = callPackage ../development/tools/pydb { };
+  
+  pyenv = callPackage ../development/python/pyenv { };
 
   pystringtemplate = callPackage ../development/python-modules/stringtemplate { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1be6baf93cb9..b5f2846a1a6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2742,18 +2742,18 @@ let
       license = "BSD-style";
     };
   });
-  
+
   dask = buildPythonPackage rec {
     name = "dask-${version}";
     version = "0.7.0";
-    
+
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/d/dask/${name}.tar.gz";
       sha256 = "3b48646e9e66ec21a6885700d39ea90e2c2a7ad5d26773a8413b570eb1a67b3e";
     };
-    
+
     propagatedBuildInputs = with self; [numpy toolz dill];
-    
+
     meta = {
       description = "Minimal task scheduling abstraction";
       homepage = "http://github.com/ContinuumIO/dask/";
@@ -2987,18 +2987,18 @@ let
       license = licenses.mit;
     };
   };
-  
+
   dill = buildPythonPackage rec {
     name = "dill-${version}";
     version = "0.2.4";
-    
+
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/d/dill/${name}.tgz";
       sha256 = "deca57da33ad2121ab1b9c4493bf8eb2b3a72b6426d4b9a3a853a073c68b97ca";
     };
-    
+
     propagatedBuildInputs = with self; [objgraph];
-    
+
     meta = {
       description = "Serialize all of python (almost)";
       homepage = http://www.cacr.caltech.edu/~mmckerns/dill.htm;
@@ -9036,21 +9036,21 @@ let
       maintainers = with maintainers; [ phreedom thoughtpolice ];
     };
   });
-  
+
   objgraph = buildPythonPackage rec {
     name = "objgraph-${version}";
     version = "2.0.1";
-    
+
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/o/objgraph/${name}.tar.gz";
       sha256 = "841de52715774ec1d0e97d9b4462d6e3e10406155f9b61f54ba7db984c45442a";
     };
-    
+
     # Tests fail with PyPy.
     disabled = isPyPy;
-    
+
     propagatedBuildInputs = with self; [pkgs.graphviz];
-    
+
     meta = {
       description = "Draws Python object reference graphs with graphviz";
       homepage = http://mg.pov.lt/objgraph/;
@@ -15071,24 +15071,24 @@ let
       license = licenses.mit;
     };
   });
-  
+
   xray = buildPythonPackage rec {
     name = "xray-${version}";
     version = "0.6.0";
-    
+
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/x/xray/${name}.tar.gz";
       sha256 = "c8c4aadb0d39662a81c259bd609f42708ff31c90012a9dd0a1f9ee56a798196f";
     };
-    
+
     buildInputs = with self; [nose];
     propagatedBuildInputs = with self; [numpy pandas];
-    
+
     meta = {
       description = "N-D labeled arrays and datasets in Python";
       homepage = https://github.com/xray/xray;
       license = licenses.asl20;
-    };  
+    };
   };
 
   youtube-dl = callPackage ../tools/misc/youtube-dl {
