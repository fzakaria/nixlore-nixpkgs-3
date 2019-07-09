From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dj-static: init at 0.0.6
Date: Tue, 09 Jul 2019 13:53:31 +0000
Message-ID: <64527.patch.058d3eb15b22@nixpkgs.nixlore.dev>
In-Reply-To: <64527@nixpkgs.nixlore.dev>
References: <64527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64527/commits/058d3eb15b22917dea187c4970135f9dd65c8c7e
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

static3 (dependency): init at 0.7.0
---
 .../python-modules/dj-static/default.nix      | 23 +++++++++++++++++
 .../python-modules/static3/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/dj-static/default.nix
 create mode 100644 pkgs/development/python-modules/static3/default.nix

diff --git a/pkgs/development/python-modules/dj-static/default.nix b/pkgs/development/python-modules/dj-static/default.nix
new file mode 100644
index 000000000000..c58db81950f4
--- /dev/null
+++ b/pkgs/development/python-modules/dj-static/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchPypi, buildPythonPackage, django, static3 }:
+
+buildPythonPackage rec {
+  pname = "dj-static";
+  version = "0.0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1vz8ij123nhg5mhr8z0wzkjcq6pvlq2damp9wgk24yb16b2w2bh3";
+  };
+
+  doCheck = true;
+
+  propagatedBuildInputs = [ django static3 ];
+
+  meta = with lib; {
+    description = "A simple Django middleware utility that allows you to properly serve static assets from production with a WSGI server like Gunicorn";
+    homepage = "https://github.com/heroku-python/dj-static";
+    maintainers = with maintainers; [ mrmebelman ];
+    license = licenses.bsd2;
+  };
+}
+
diff --git a/pkgs/development/python-modules/static3/default.nix b/pkgs/development/python-modules/static3/default.nix
new file mode 100644
index 000000000000..6925356871b9
--- /dev/null
+++ b/pkgs/development/python-modules/static3/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub, buildPythonPackage, genshi, pytestCheckHook, pytest-cov, webtest }:
+
+buildPythonPackage rec {
+  pname = "static3";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "rmohr";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uFgv+57/UZs4KoOdkFxbvTEDQrJbb0iYJ5JoWWN4yFY=";
+  };
+
+  propagatedBuildInputs = [ genshi ];
+
+  checkInputs = [ pytestCheckHook pytest-cov webtest ];
+
+  meta = with lib; {
+    description = "A really simple WSGI way to serve static (or mixed) content";
+    homepage = "https://github.com/rmohr/static3";
+    maintainers = with maintainers; [ mrmebelman ];
+    license = licenses.lgpl21Plus;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fc08d1d688a..baec6ccd22b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2676,6 +2676,8 @@ in {
 
   dj-search-url = callPackage ../development/python-modules/dj-search-url { };
 
+  dj-static = callPackage ../development/python-modules/dj-static { };
+
   dkimpy = callPackage ../development/python-modules/dkimpy { };
 
   dlib = callPackage ../development/python-modules/dlib {
@@ -10612,6 +10614,8 @@ in {
 
   stashy = callPackage ../development/python-modules/stashy { };
 
+  static3 = callPackage ../development/python-modules/static3 { };
+
   staticjinja = callPackage ../development/python-modules/staticjinja { };
 
   statistics = callPackage ../development/python-modules/statistics { };
