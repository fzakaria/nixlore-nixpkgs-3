From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Python: buildPyPIPackage and buildPyPIApplication
Date: Tue, 26 Apr 2016 13:19:59 +0000
Message-ID: <15007.patch.69fc55d40c37@nixpkgs.nixlore.dev>
In-Reply-To: <15007@nixpkgs.nixlore.dev>
References: <15007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15007/commits/69fc55d40c37270c310685d2fb88d29428ecc093
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/generic/buildpypi.nix      | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 10 ++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/generic/buildpypi.nix

diff --git a/pkgs/development/python-modules/generic/buildpypi.nix b/pkgs/development/python-modules/generic/buildpypi.nix
new file mode 100644
index 000000000000..0144bf705c19
--- /dev/null
+++ b/pkgs/development/python-modules/generic/buildpypi.nix
@@ -0,0 +1,25 @@
+/* This function wraps buildPythonPackage and uses pre-fetched data from PyPI to build a package.
+*/
+{ buildPythonPackage
+, pypi-sources
+, fetchurl
+}:
+
+{ name
+, version ? ""
+, ... } @ attrs:
+
+let
+  # Whether to actually use PyPI
+  pypi = !(builtins.hasAttr "src" attrs || builtins.hasAttr "srcs" attrs);
+
+  # Use Meta data from PyPI
+  pypimeta = if pypi then pypi-sources.${name}.meta else {};
+
+  # Version. When specified, use that.
+  # Otherwise, if src is not given and there is a PyPI source available, then use the latest version available.
+  version = attrs.version or (if pypi && builtins.hasAttr name pypi-sources then pypi-sources.${name}.latest_version else "");
+  # Use src if given. Otherwise, pick the right version via PyPI.
+  src = attrs.src or attrs.srcs or (fetchurl pypi-sources.${name}.versions.${version});
+
+in buildPythonPackage ( attrs // {name = name + "-" + version; src=src; meta = pypimeta // attrs.meta;} )
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa57685b05a2..37d0356aa962 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25,6 +25,16 @@ let
 
   pypi-sources = builtins.fromJSON (builtins.readFile ../development/python-modules/pypi-sources.json);
 
+  buildPyPIPackage = makeOverridable (callPackage ../development/python-modules/generic/buildpypi.nix {
+    buildPythonPackage = buildPythonPackage;
+    inherit pypi-sources;
+  });
+
+  buildPyPIApplication = makeOverridable (callPackage ../development/python-modules/generic/buildpypi.nix {
+    buildPythonPackage = buildPythonApplication;
+    inherit pypi-sources;
+  });
+
   # Unique python version identifier
   pythonName =
     if isPy26 then "python26" else
