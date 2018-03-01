From: "Andrew Swanson" <a.swan89@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] added ReParser to python-package
Date: Thu, 01 Mar 2018 21:29:06 +0000
Message-ID: <36189.patch.a650c856cc30@nixpkgs.nixlore.dev>
In-Reply-To: <36189@nixpkgs.nixlore.dev>
References: <36189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36189/commits/a650c856cc30a307d680fa19a402665c49dbcc7b
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ReParser/default.nix       | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/ReParser/default.nix

diff --git a/pkgs/development/python-modules/ReParser/default.nix b/pkgs/development/python-modules/ReParser/default.nix
new file mode 100644
index 000000000000..fe747f04842c
--- /dev/null
+++ b/pkgs/development/python-modules/ReParser/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "ReParser";
+  version = "1.4.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0nniqb69xr0fv7ydlmrr877wyyjb61nlayka7xr08vlxl9caz776";
+  };
+
+  name = "${pname}-${version}";
+
+  meta = {
+    homepage = https://github.com/xmikos/reparser;
+    description = "Simple regex-based lexer/parser for inline markup";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b58728ba1687..3420f36f1dfa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -400,6 +400,8 @@ in {
 
   relatorio = callPackage ../development/python-modules/relatorio { };
 
+  ReParser = callPackage ../development/python-modules/ReParser { };
+
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
   rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl {});
