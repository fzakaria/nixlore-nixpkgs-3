From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] pythonPackages.sqlalchemy-utils: -> 0.33.6
Date: Tue, 13 Nov 2018 21:44:37 +0000
Message-ID: <50328.patch.36bb17b920df@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/36bb17b920df1b4e511febb0746b4ed70e340ef8
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-utils/default.nix              | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy-utils/default.nix

diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
new file mode 100644
index 000000000000..2764af4c8105
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, six
+, sqlalchemy
+, pytest
+, flexmock
+, mock
+, python-dateutil
+, pytz
+}:
+
+buildPythonPackage rec {
+  pname = "SQLAlchemy-Utils";
+  version = "0.33.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "45ab41c90bfb8dd676e83179be3088b3f2d64b613e3b590187163dd941c22d4c";
+  };
+  checkInputs = [ pytest flexmock mock python-dateutil pytz ];
+  buildInputs = [ six sqlalchemy ];
+
+  meta = with lib; {
+    homepage = https://github.com/kvesteri/sqlalchemy-utils;
+    description = "Various utility functions and datatypes for SQLAlchemy.";
+    license = licenses.bsd;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5304213d3f26..af80af912516 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7101,6 +7101,8 @@ in {
 
   sqlalchemy_migrate = callPackage ../development/python-modules/sqlalchemy-migrate { };
 
+  sqlalchemy-utils = callPackage ../development/python-modules/sqlalchemy-utils { };
+
   sqlparse = buildPythonPackage rec {
     name = "sqlparse-${version}";
     version = "0.2.2";
