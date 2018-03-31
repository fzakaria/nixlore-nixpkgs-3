From: "Andrew Swanson" <andrew@swanso.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.ReParser: init at 1.4.3
Date: Sat, 31 Mar 2018 19:52:29 +0000
Message-ID: <38255.patch.246bd122ff42@nixpkgs.nixlore.dev>
In-Reply-To: <38255@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255/commits/246bd122ff4227e78947381c45d9691f63b50d41
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ReParser/default.nix       | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/ReParser/default.nix

diff --git a/pkgs/development/python-modules/ReParser/default.nix b/pkgs/development/python-modules/ReParser/default.nix
new file mode 100644
index 000000000000..270e1fe9de87
--- /dev/null
+++ b/pkgs/development/python-modules/ReParser/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, isPy3k
+, fetchPypi 
+}:
+
+buildPythonPackage rec {
+  pname = "ReParser";
+  version = "1.4.3";
+  disabled = !isPy3k;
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
index a371ea7acfed..eb48aac6fbb9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -402,6 +402,8 @@ in {
 
   readlike = callPackage  ../development/python-modules/readlike { };
 
+  ReParser = callPackage ../development/python-modules/ReParser { };
+
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
   rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl {});
