From: "Jean-Francois Roche" <jfroche@affinitic.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add pre-commit and its dependencies
Date: Fri, 26 Oct 2018 16:05:40 +0000
Message-ID: <49163.patch.3b93708f4f7f@nixpkgs.nixlore.dev>
In-Reply-To: <49163@nixpkgs.nixlore.dev>
References: <49163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49163/commits/3b93708f4f7f57d3487125c6931618ced40d5bf8
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pre-commit is "a framework for managing and maintaining multi-language
pre-commit hooks". More info here: https://pre-commit.com
---
 maintainers/maintainer-list.nix               |  5 ++
 .../importlib-metadata/default.nix            | 31 ++++++++++++
 .../importlib-resources/default.nix           | 30 ++++++++++++
 .../python-modules/pre-commit/default.nix     | 47 +++++++++++++++++++
 .../setuptools-markdown/default.nix           | 27 +++++++++++
 pkgs/top-level/python-packages.nix            |  5 ++
 6 files changed, 145 insertions(+)
 create mode 100644 pkgs/development/python-modules/importlib-metadata/default.nix
 create mode 100644 pkgs/development/python-modules/importlib-resources/default.nix
 create mode 100644 pkgs/development/python-modules/pre-commit/default.nix
 create mode 100644 pkgs/development/python-modules/setuptools-markdown/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 22ea07b9f118..096b01afb748 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1942,6 +1942,11 @@
     github = "jfrankenau";
     name = "Johannes Frankenau";
   };
+  jfroche = {
+    email = "jfroche@affinitic.be";
+    github = "jfroche";
+    name = "Jean-François Roche";
+  };
   jgeerds = {
     email = "jascha@geerds.org";
     github = "jgeerds";
diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
new file mode 100644
index 000000000000..f2a7adf984a5
--- /dev/null
+++ b/pkgs/development/python-modules/importlib-metadata/default.nix
@@ -0,0 +1,31 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, recursivePthLoader
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname = "importlib_metadata";
+  version = "0.6";
+  name = "importlib_metadata";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "074v6mq5dbbr0y697fgajm503sg83faxzvwz41jxy6h0z622rc1n";
+  };
+
+  pythonPath = [ recursivePthLoader ];
+
+  doCheck = false;
+  propagatedBuildInputs = [ ];
+
+  meta = {
+    description = "Read metadata from Python packages";
+    homepage = https://gitlab.com/python-devs/importlib_metadata;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jfroche ];
+  };
+}
diff --git a/pkgs/development/python-modules/importlib-resources/default.nix b/pkgs/development/python-modules/importlib-resources/default.nix
new file mode 100644
index 000000000000..a6db5d03ea70
--- /dev/null
+++ b/pkgs/development/python-modules/importlib-resources/default.nix
@@ -0,0 +1,30 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, recursivePthLoader
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname = "importlib_resources";
+  version = "1.0.1";
+  name = "importlib_resources";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1yrf2nyrxigi3f6h4kj7sqxzb4dwkqgqrcb2saprn55ccbh59x3k";
+  };
+
+  disabled = !isPy3k;
+
+  pythonPath = [ recursivePthLoader ];
+  doCheck = false;
+  propagatedBuildInputs = [ ];
+
+  meta = {
+    description = "Read resources from Python packages";
+    homepage = https://gitlab.com/python-devs/importlib_resources;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jfroche ];
+  };
+}
diff --git a/pkgs/development/python-modules/pre-commit/default.nix b/pkgs/development/python-modules/pre-commit/default.nix
new file mode 100644
index 000000000000..a196eabbc973
--- /dev/null
+++ b/pkgs/development/python-modules/pre-commit/default.nix
@@ -0,0 +1,47 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, recursivePthLoader
+, pyaml
+, identify
+, nodeenv
+, virtualenv
+, aspy-yaml
+, six
+, cached-property
+, importlib-resources
+, importlib-metadata
+, toml
+, cfgv
+, python36
+}:
+
+buildPythonPackage rec {
+  pname = "pre_commit";
+  version = "1.12.0";
+  name = "${pname}-${version}";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    sha256 = "0q95s22vs0jcbr7k9i0qgq7s30pfcicjkad0bqblb1y5w65bshkm";
+  };
+
+  doCheck = false;
+  propagatedBuildInputs = [ pyaml identify nodeenv virtualenv aspy-yaml six cached-property toml cfgv importlib-resources importlib-metadata];
+
+  postInstall = ''
+    export PYTHONPATH="$out/lib/${python36.libPrefix}/site-packages:$PYTHONPATH"
+    for i in "$out/bin/"*
+    do
+      wrapProgram "$i" --set PYTHONPATH $PYTHONPATH
+    done
+  '';
+
+  meta = {
+    description = "A framework for managing and maintaining multi-language pre-commit hooks.";
+    homepage = https://pre-commit.com/;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfroche ];
+  };
+}
diff --git a/pkgs/development/python-modules/setuptools-markdown/default.nix b/pkgs/development/python-modules/setuptools-markdown/default.nix
new file mode 100644
index 000000000000..44f848a7ce73
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools-markdown/default.nix
@@ -0,0 +1,27 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, recursivePthLoader
+, pypandoc
+}:
+
+buildPythonPackage rec {
+  pname = "setuptools-markdown";
+  version = "0.2";
+  name = "setuptools_markdown";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xzx2krdn2g1kw949mvxkxkc1gflpqmrj9lxdnvdpds3wds66nh6";
+  };
+
+  propagatedBuildInputs = [ pypandoc ];
+  pythonPath = [ recursivePthLoader ];
+  doCheck = false;
+  meta = {
+    description = "Use Markdown for your project description";
+    homepage = https://github.com/msabramo/setuptools-markdown;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfroche ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c5870b529c1..2b7f9d3a589d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11054,6 +11054,11 @@ EOF
     inherit python;
   })).python;
 
+  importlib-metadata = callPackage ../development/python-modules/importlib-metadata { };
+  importlib-resources = callPackage ../development/python-modules/importlib-resources { };
+  setuptools-markdown = callPackage ../development/python-modules/setuptools-markdown { };
+  pre-commit = callPackage ../development/python-modules/pre-commit { };
+
 });
 
 in fix' (extends overrides packages)
