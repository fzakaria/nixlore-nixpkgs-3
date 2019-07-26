From: "Daniel Wheeler" <daniel.wheeler2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.fastapi: init at 0.33.0
Date: Fri, 26 Jul 2019 16:35:20 +0000
Message-ID: <65425.patch.b57f64f7b991@nixpkgs.nixlore.dev>
In-Reply-To: <65425@nixpkgs.nixlore.dev>
References: <65425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65425/commits/b57f64f7b991c6f027f0327f564b90401c7b8204
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastapi/default.nix        | 40 +++++++++++++++++++
 .../python-modules/fastapi/setup.py.patch     | 13 ++++++
 pkgs/top-level/python-packages.nix            |  1 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi/default.nix
 create mode 100644 pkgs/development/python-modules/fastapi/setup.py.patch

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
new file mode 100644
index 000000000000..89431d8b52f8
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, uvicorn
+, starlette
+, pydantic
+, python
+, isPy3k
+, which
+}:
+
+buildPythonPackage rec {
+  pname = "fastapi";
+  version = "0.33.0";
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1mc8ljfk6xyn2cq725s8hgapp62z5mylzw9akvkhwwz3bh8m5a7f";
+  };
+
+  propagatedBuildInputs = [
+    uvicorn
+    starlette
+    pydantic
+  ];
+
+  patches = [ ./setup.py.patch ];
+
+  checkPhase = ''
+    ${python.interpreter} -c "from fastapi import FastAPI; app = FastAPI()"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/tiangolo/fastapi";
+    description = "FastAPI framework, high performance, easy to learn, fast to code, ready for production";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wd15 ];
+  };
+}
diff --git a/pkgs/development/python-modules/fastapi/setup.py.patch b/pkgs/development/python-modules/fastapi/setup.py.patch
new file mode 100644
index 000000000000..43661343d744
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi/setup.py.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index ccc3d2b..77ce446 100644
+--- a/setup.py
++++ b/setup.py
+@@ -10,7 +10,7 @@ package_data = \
+ {'': ['*']}
+ 
+ install_requires = \
+-['starlette >=0.11.1,<=0.12.0', 'pydantic >=0.30,<=0.30.0']
++['starlette >=0.11.1', 'pydantic >=0.30']
+ 
+ extras_require = \
+ {'all': ['requests',
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ac4b3864f36..89ed1994ed4e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5988,6 +5988,7 @@ in {
 
   pydantic = callPackage ../development/python-modules/pydantic { };
 
+  fastapi = callPackage ../development/python-modules/fastapi { };
 });
 
 in fix' (extends overrides packages)
