From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.pytest-mysql: init at 2.0.1
Date: Mon, 17 Feb 2020 09:07:35 +0000
Message-ID: <80344.patch.197beed52b33@nixpkgs.nixlore.dev>
In-Reply-To: <80344@nixpkgs.nixlore.dev>
References: <80344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80344/commits/197beed52b3339a01a700dd9fc8ca9f3f73a9ab7
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-mysql/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-mysql/default.nix

diff --git a/pkgs/development/python-modules/pytest-mysql/default.nix b/pkgs/development/python-modules/pytest-mysql/default.nix
new file mode 100644
index 000000000000..086de4c3f91e
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-mysql/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, isPy3k
+, mock
+, mirakuru
+, mysqlclient
+, port-for
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-mysql";
+  version = "2.0.1";
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "ClearcodeHQ";
+    repo = pname;
+    rev = "v" + version;
+    sha256 = "18z7br80hj46cnmj9jflbyzlgxxn5qmwqz7iqwsl4ynzipfx81hd";
+  };
+  
+  propagatedBuildInputs = [ mirakuru mysqlclient port-for pytest ];
+ 
+  checkInputs = [ mock pytest ];
+ 
+  checkPhase = ''
+    # deselect test_mysql.py because that requires a running mysqld 
+    pytest tests -k 'not test_mysql.py'
+  '';
+ 
+  meta = with lib; {
+    description = "MySQL process and client fixtures for pytest";
+    homepage = "https://github.com/ClearcodeHQ/pytest-mysql";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be280dbad8c6..a77341903d59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1226,6 +1226,8 @@ in {
 
   pytest-mypy = callPackage ../development/python-modules/pytest-mypy { };
 
+  pytest-mysql = callPackage ../development/python-modules/pytest-mysql { };
+
   pytest-ordering = callPackage ../development/python-modules/pytest-ordering { };
 
   pytest-pylint = callPackage ../development/python-modules/pytest-pylint { };
