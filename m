From: "Jeroen de Haas" <qqlq@nullptr.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.dash: init at 1.3.0
Date: Thu, 19 Sep 2019 18:00:12 +0000
Message-ID: <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
In-Reply-To: <69110@nixpkgs.nixlore.dev>
References: <69110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69110/commits/43a6a2082637c8b49917d4f525c16647eb9c115c
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces Dash, a framework for building data-driven web
applications. Dash is split into various packages. This commit adds
those as well.
---
 .../dash-core-components/default.nix          | 25 +++++++++++
 .../dash-html-components/default.nix          | 25 +++++++++++
 .../python-modules/dash-renderer/default.nix  | 25 +++++++++++
 .../python-modules/dash-table/default.nix     | 25 +++++++++++
 .../python-modules/dash/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 10 +++++
 6 files changed, 154 insertions(+)
 create mode 100644 pkgs/development/python-modules/dash-core-components/default.nix
 create mode 100644 pkgs/development/python-modules/dash-html-components/default.nix
 create mode 100644 pkgs/development/python-modules/dash-renderer/default.nix
 create mode 100644 pkgs/development/python-modules/dash-table/default.nix
 create mode 100644 pkgs/development/python-modules/dash/default.nix

diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
new file mode 100644
index 000000000000..ca1539e9c5b9
--- /dev/null
+++ b/pkgs/development/python-modules/dash-core-components/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "dash-core-components";
+  version = "1.2.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "dash_core_components";
+    sha256 = "910c158081c337c56c6d0a3f617a5bdb275933ffa513ea4ed2448c682650edf6";
+  };
+
+  doCheck = false; # no tests
+
+  meta = with lib; {
+    description = "A Dash component starter pack";
+    homepage = https://github.com/plotly/dash-core-components;
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ jdehaas ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/dash-html-components/default.nix b/pkgs/development/python-modules/dash-html-components/default.nix
new file mode 100644
index 000000000000..6eae01a8ccca
--- /dev/null
+++ b/pkgs/development/python-modules/dash-html-components/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "dash-html-components";
+  version = "1.0.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "dash_html_components";
+    sha256 = "7d7e80bf12635eb7d281fb0e7dd4b6e53f10dd57e3384ea5044c44ab16454fe4";
+  };
+
+  doCheck = false; # no tests
+
+  meta = with lib; {
+    description = "Vanilla HTML components for Dash";
+    homepage = https://github.com/plotly/dash-html-components;
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ jdehaas ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/dash-renderer/default.nix b/pkgs/development/python-modules/dash-renderer/default.nix
new file mode 100644
index 000000000000..9e16ae3ba3cb
--- /dev/null
+++ b/pkgs/development/python-modules/dash-renderer/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "dash-renderer";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "dash_renderer";
+    sha256 = "eca9a3ee9604f349912aa7956cdce547378937d9e9491d3bf02f719cfea278e0";
+  };
+
+  doCheck = false; # no tests
+
+  meta = with lib; {
+    description = "Front-end component renderer for Dash";
+    homepage = https://github.com/plotly/dash-renderer;
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ jdehaas ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/dash-table/default.nix b/pkgs/development/python-modules/dash-table/default.nix
new file mode 100644
index 000000000000..f50fc207ec8b
--- /dev/null
+++ b/pkgs/development/python-modules/dash-table/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "dash-table";
+  version = "4.3.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "dash_table";
+    sha256 = "ca6855dcf95136f19e0ab273c48caf8a5529f2a614bbc5ae02c04e5d0284db33";
+  };
+
+  doCheck = false; # no tests
+
+  meta = with lib; {
+    description = "A first-class interactive DataTable for Dash";
+    homepage = https://github.com/plotly/dash-core-components;
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ jdehaas ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
new file mode 100644
index 000000000000..377098c6ec41
--- /dev/null
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+# install deps
+, dash-core-components
+, dash-html-components
+, dash-renderer
+, dash-table
+, flask
+, flask-compress
+, future
+, plotly
+}:
+
+buildPythonPackage rec {
+  pname = "dash";
+  version = "1.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "418cc08bd546b8c365986dd49c3f1cb6076b5b660829db68d05fd910f9d0a8f7";
+  };
+
+  propagatedBuildInputs = [
+    dash-core-components
+    dash-html-components
+    dash-renderer
+    dash-table
+    future
+    flask
+    flask-compress
+    plotly
+  ];
+
+  doCheck = false; # no tests included
+
+  meta = with lib; {
+    description = "Framework for building analytical web applications";
+    homepage = https://plot.ly/dash/;
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ jdehaas ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f9f0d6627c0..d2d0b43c9055 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2117,6 +2117,16 @@ in {
 
   darcsver = callPackage ../development/python-modules/darcsver { };
 
+  dash = callPackage ../development/python-modules/dash { };
+
+  dash-core-components = callPackage ../development/python-modules/dash-core-components { };
+
+  dash-html-components = callPackage ../development/python-modules/dash-html-components { };
+
+  dash-renderer = callPackage ../development/python-modules/dash-renderer { };
+
+  dash-table = callPackage ../development/python-modules/dash-table { };
+
   dask = callPackage ../development/python-modules/dask { };
 
   dask-glm = callPackage ../development/python-modules/dask-glm { };
