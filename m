From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pluggy_0_8: init at 0.8.1
Date: Mon, 08 Jul 2019 14:04:52 +0000
Message-ID: <64445.patch.b6162804e5f6@nixpkgs.nixlore.dev>
In-Reply-To: <64445@nixpkgs.nixlore.dev>
References: <64445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64445/commits/b6162804e5f6a926de3cf83db625a23ece0f7fee
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pluggy/0_8.nix | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pluggy/0_8.nix

diff --git a/pkgs/development/python-modules/pluggy/0_8.nix b/pkgs/development/python-modules/pluggy/0_8.nix
new file mode 100644
index 000000000000..a417880f5e21
--- /dev/null
+++ b/pkgs/development/python-modules/pluggy/0_8.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools_scm
+, importlib-metadata
+}:
+
+buildPythonPackage rec {
+  pname = "pluggy";
+  version = "0.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8ddc32f03971bfdf900a81961a48ccf2fb677cf7715108f85295c67405798616";
+  };
+
+  checkPhase = ''
+    py.test
+  '';
+
+  # To prevent infinite recursion with pytest
+  doCheck = false;
+
+  nativeBuildInputs = [ setuptools_scm ];
+
+  propagatedBuildInputs = [ importlib-metadata ];
+
+  meta = with lib; {
+    description = "Plugin and hook calling mechanisms for Python";
+    homepage = "https://github.com/pytest-dev/pluggy";
+    license = licenses.mit;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ace40b3b2095..6836a90cc285 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5293,6 +5293,8 @@ in {
 
   pluggy = callPackage ../development/python-modules/pluggy {};
 
+  pluggy_0_8 = callPackage ../development/python-modules/pluggy/0_8.nix {};
+
   xcffib = callPackage ../development/python-modules/xcffib {};
 
   pafy = callPackage ../development/python-modules/pafy { };
