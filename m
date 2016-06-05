From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Python: buildPyPIPackage and buildPyPIApplication
Date: Sun, 05 Jun 2016 16:03:10 +0000
Message-ID: <16005.patch.a45685ee60fa@nixpkgs.nixlore.dev>
In-Reply-To: <16005@nixpkgs.nixlore.dev>
References: <16005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16005/commits/a45685ee60fac65e0c42e1b329b331ceb703c11a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two functions wrap respectively buildPythonPackage and buildPythonApplication, but use by default a repository with metadata retrieved from PyPI.
---
 .../interpreters/python/buildpypi.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 +++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/buildpypi.nix

diff --git a/pkgs/development/interpreters/python/buildpypi.nix b/pkgs/development/interpreters/python/buildpypi.nix
new file mode 100644
index 000000000000..ef352154de7c
--- /dev/null
+++ b/pkgs/development/interpreters/python/buildpypi.nix
@@ -0,0 +1,35 @@
+/* This function wraps buildPythonPackage and uses pre-fetched data from PyPI to build a package.
+*/
+{ buildPythonPackage
+, fetchurl
+, fetchgit
+, lib
+}:
+
+
+{ name
+, version ? ""
+, ... } @ attrs:
+
+let
+  pypi-src = fetchgit {
+    url = "https://github.com/FRidh/srcs-pypi.git";
+    rev = "12bc2a4cbcec42a867e4cc2fdef67e76b2c0b169";
+    sha256 = "0j3fhfnj36wsm6z3r0mnsr7c90vihi1j61nwdz31dz4y2r0w2vg4";
+  };
+
+  data = import (pypi-src) {inherit name;};
+
+  # Whether to actually use PyPI
+  pypi = !(builtins.hasAttr "src" attrs || builtins.hasAttr "srcs" attrs);
+
+  # Use Meta data from PyPI
+  pypimeta = if pypi then data.meta else {};
+
+  # Version. When specified, use that.
+  # Otherwise, if src is not given and there is a PyPI source available, then use the latest version available.
+  version = attrs.version or (if pypi then data.latest_version else "");
+  # Use src if given. Otherwise, pick the right version via PyPI.
+  src = attrs.src or attrs.srcs or (fetchurl data.versions.${version});
+
+in buildPythonPackage ( attrs // {name = name + "-" + version; src=src; meta = pypimeta;} )
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f6c2e2ac885..734ff4ebc6b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27,6 +27,14 @@ let
 
   buildPythonApplication = args: buildPythonPackage ({namePrefix="";} // args );
 
+  buildPyPIPackage = makeOverridable (callPackage ../development/interpreters/python/buildpypi.nix {
+    buildPythonPackage = buildPythonPackage;
+  });
+
+  buildPyPIApplication = makeOverridable (callPackage ../development/interpreters/python/buildpypi.nix {
+    buildPythonPackage = buildPythonApplication;
+  });
+
 in {
 
   inherit python bootstrapped-pip isPy26 isPy27 isPy33 isPy34 isPy35 isPy36 isPyPy isPy3k mkPythonDerivation buildPythonPackage buildPythonApplication;
