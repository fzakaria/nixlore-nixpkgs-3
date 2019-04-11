From: "sveitser" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python.pkgs.pytest-watch: init at 4.2.0
Date: Thu, 11 Apr 2019 03:00:42 +0000
Message-ID: <59295.patch.9ecde5cc8cf5@nixpkgs.nixlore.dev>
In-Reply-To: <59295@nixpkgs.nixlore.dev>
References: <59295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59295/commits/9ecde5cc8cf523e664d7fa8d3eb6abf2b2a98507
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-watch/default.nix   | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-watch/default.nix

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
new file mode 100644
index 000000000000..ca0ab433014f
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, colorama
+, docopt
+, pytest
+, watchdog
+}:
+
+buildPythonPackage rec {
+
+  pname = "pytest-watch";
+  version = "4.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1fflnd3varpqy8yzcs451n8h7wmjyx1408qdin5p2qdksl1ny4q6";
+  };
+
+  propagatedBuildInputs = [ colorama docopt watchdog pytest ];
+
+  meta = with stdenv.lib; {
+    description = "A zero-config CLI tool that runs pytest on file change";
+    homepage    = https://github.com/joeyespo/pytest-watch;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ sveitser ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26205eaec429..e011d3afe443 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1627,6 +1627,8 @@ in {
 
   pytest-warnings = callPackage ../development/python-modules/pytest-warnings { };
 
+  pytest-watch = callPackage ../development/python-modules/pytest-watch { };
+
   pytestpep8 = callPackage ../development/python-modules/pytest-pep8 { };
 
   pytest-pep257 = callPackage ../development/python-modules/pytest-pep257 { };
