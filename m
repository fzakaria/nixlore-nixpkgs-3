From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] pythonPackages.pytest-tornado5: init at 1.0.0
Date: Mon, 05 Nov 2018 22:54:51 +0000
Message-ID: <49807.patch.a0e9d8a0eb64@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/a0e9d8a0eb64af6b0a16bcd752ca63672de26771
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-tornado5/default.nix               | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-tornado5/default.nix

diff --git a/pkgs/development/python-modules/pytest-tornado5/default.nix b/pkgs/development/python-modules/pytest-tornado5/default.nix
new file mode 100644
index 000000000000..845997ba4a71
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-tornado5/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pytest
+, tornado
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-tornado5";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1deadb5e27d2d44d112e0eb5d969ac9c079c75232062db57072372a3f5f366af";
+  };
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ pytest tornado ];
+
+  doCheck = !isPy27;
+
+  meta = with stdenv.lib; {
+    description = "A py.test plugin providing fixtures and markers to simplify testing of asynchronous tornado applications";
+    homepage = https://github.com/vidartf/pytest-tornado;
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b12aec58827b..2596703e0259 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -617,6 +617,8 @@ in {
 
   pytest-tornado = callPackage ../development/python-modules/pytest-tornado { };
 
+  pytest-tornado5 = callPackage ../development/python-modules/pytest-tornado5 { };
+
   python-binance = callPackage ../development/python-modules/python-binance { };
 
   python-hosts = callPackage ../development/python-modules/python-hosts { };
