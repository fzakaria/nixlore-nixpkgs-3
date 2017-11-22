From: "Matan Shenhav" <matan.shenhav@sievo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jupyterhub: init at 0.8.1
Date: Wed, 22 Nov 2017 22:11:29 +0000
Message-ID: <31950.patch.99841ae30051@nixpkgs.nixlore.dev>
In-Reply-To: <31950@nixpkgs.nixlore.dev>
References: <31950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31950/commits/99841ae300519ae68dc79288518243b17e50f976
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../python-modules/jupyterhub/default.nix     | 54 +++++++++++++++++++
 .../python-modules/python-oauth2/default.nix  | 25 +++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyterhub/default.nix
 create mode 100644 pkgs/development/python-modules/python-oauth2/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0aed862af522..a9e020fb9de0 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -286,6 +286,7 @@
   ironpinguin = "Michele Catalano <michele@catalano.de>";
   ivan-tkatchev = "Ivan Tkatchev <tkatchev@gmail.com>";
   ixmatus = "Parnell Springmeyer <parnell@digitalmentat.com>";
+  ixxie = "Matan Bendix Shenhav <matan@fluxcraft.net>";
   j-keck = "Jürgen Keck <jhyphenkeck@gmail.com>";
   jagajaga = "Arseniy Seroka <ars.seroka@gmail.com>";
   jammerful = "jammerful <jammerful@gmail.com>";
diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
new file mode 100644
index 000000000000..a874f42906c7
--- /dev/null
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, python
+, buildPythonPackage
+, fetchPypi
+, alembic
+, ipython
+, jinja2
+, python-oauth2
+, pamela
+, sqlalchemy
+, tornado
+, traitlets
+, requests
+, nodejs-8_x
+}:
+
+buildPythonPackage rec {
+  pname = "jupyterhub";
+  version = "0.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "100cf18d539802807a45450d38fefbb376cf1c810f3b1b31be31638829a5c69c";
+  };
+
+  preBuild = "mkdir .home; HOME=$PWD/.home";
+  
+  buildInputs =
+    [
+      requests
+      nodejs-8_x
+    ];
+
+  propagatedBuildInputs =
+    [
+      alembic
+      ipython
+      jinja2
+      python-oauth2
+      pamela
+      sqlalchemy
+      tornado
+      traitlets
+    ];
+
+  doCheck = false;
+      
+  meta = with lib; {
+    description = "Serves multiple Jupyter notebook instances";
+    homepage = http://jupyter.org/;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ixxie ];
+  };
+}
diff --git a/pkgs/development/python-modules/python-oauth2/default.nix b/pkgs/development/python-modules/python-oauth2/default.nix
new file mode 100644
index 000000000000..62827c7df449
--- /dev/null
+++ b/pkgs/development/python-modules/python-oauth2/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, python
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "python-oauth2";
+  version = "1.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0a1d0qnlgm07wq9r9bbm5jqkqry73w34m87p0141bk76lg7bb0sm";
+  };
+
+  # attempts to run mysql
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Framework that aims at making it easy to provide authentication via OAuth 2.0 within an application stack";
+    homepage =  https://github.com/wndhydrnt/python-oauth2;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ixxie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad1d50324f60..f9b16c9f3fb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10042,6 +10042,8 @@ in {
 
   jupyter_core = callPackage ../development/python-modules/jupyter_core { };
 
+  jupyterhub = callPackage ../development/python-modules/jupyterhub { };
+
   jsonpath_rw = buildPythonPackage rec {
     name = "jsonpath-rw-${version}";
     version = "1.4.0";
@@ -10321,6 +10323,8 @@ in {
     ];
   };
 
+  python-oauth2 = callPackage ../development/python-modules/python-oauth2 { };
+
   python-Levenshtein = buildPythonPackage rec {
     name = "python-Levenshtein-${version}";
     version = "0.12.0";
