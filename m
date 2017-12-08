From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.rdflib: 4.1.2 -> 4.2.1
Date: Fri, 08 Dec 2017 16:27:32 +0000
Message-ID: <32455.patch.493c15816a78@nixpkgs.nixlore.dev>
In-Reply-To: <32455@nixpkgs.nixlore.dev>
References: <32455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32455/commits/493c15816a780e6212322fcc1bbbc2cf2dcd2f4a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rdflib/default.nix         | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 19 +-------------
 2 files changed, 26 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/rdflib/default.nix

diff --git a/pkgs/development/python-modules/rdflib/default.nix b/pkgs/development/python-modules/rdflib/default.nix
new file mode 100644
index 000000000000..52742e2c7b42
--- /dev/null
+++ b/pkgs/development/python-modules/rdflib/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, fetchurl, isPy3k, nose
+, html5lib, isodate, networkx, pyparsing, SPARQLWrapper }:
+
+buildPythonPackage rec {
+  name = "rdflib-4.2.2";
+
+  src = fetchurl {
+    url = "mirror://pypi/r/rdflib/${name}.tar.gz";
+    sha256 = "0398c714znnhaa2x7v51b269hk20iz073knq2mvmqp2ma92z27fs";
+  };
+
+  #    File "/tmp/nix-build-python3.6-rdflib-4.2.2.drv-0/rdflib-4.2.2/rdflib/__init__.py", line 99, in <module>
+  #      unichr(0x10FFFF)
+  #  NameError: name 'unichr' is not defined
+  doCheck = !isPy3k;
+
+  buildInputs = [ nose ];
+  propagatedBuildInputs = [ isodate html5lib networkx pyparsing SPARQLWrapper ];
+
+  meta = {
+    description = "A Python library for working with RDF, a simple yet powerful language for representing information";
+    homepage = http://www.rdflib.net/;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c81bc49600da..7ba39946d38b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17305,24 +17305,7 @@ in {
   };
 
 
-  rdflib = buildPythonPackage (rec {
-    name = "rdflib-4.1.2";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/r/rdflib/${name}.tar.gz";
-      sha256 = "0kvaf332cqbi47rqzlpdx4mbkvw12mkrzkj8n9l19wk713d4py9w";
-    };
-
-    # error: invalid command 'test'
-    doCheck = false;
-
-    propagatedBuildInputs = with self; [ isodate html5lib SPARQLWrapper ];
-
-    meta = {
-      description = "A Python library for working with RDF, a simple yet powerful language for representing information";
-      homepage = http://www.rdflib.net/;
-    };
-  });
+  rdflib = callPackage ../development/python-modules/rdflib { };
 
   isodate = buildPythonPackage rec {
     name = "isodate-${version}";
