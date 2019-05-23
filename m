From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] pythonPackages.pytest-translations: init at 2.0.0
Date: Thu, 23 May 2019 22:12:29 +0000
Message-ID: <61977.patch.57d7882b386a@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/57d7882b386add86a98718a664bc6d5d9f0b7bd8
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-translations/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-translations/default.nix

diff --git a/pkgs/development/python-modules/pytest-translations/default.nix b/pkgs/development/python-modules/pytest-translations/default.nix
new file mode 100644
index 000000000000..124827392eb8
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-translations/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pbr
+, pyenchant
+, polib
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-translations";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "025wh3rqlv82w7j5632wng6524np9w4a4vj803jcbk26hzlsanlg";
+  };
+
+  buildInputs = [
+    pytest
+    pbr
+    pyenchant
+    polib
+  ];
+
+  meta = with stdenv.lib; {
+    license = licenses.asl20;
+    homepage = https://github.com/Thermondo/pytest-translations;
+    description = "Tests translation files with pytest";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94f55b72d39d..dd33f207a6e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -808,6 +808,8 @@ in {
 
   pytest-tornado = callPackage ../development/python-modules/pytest-tornado { };
 
+  pytest-translations = callPackage ../development/python-modules/pytest-translations { };
+
   python-binance = callPackage ../development/python-modules/python-binance { };
 
   python-dbusmock = callPackage ../development/python-modules/python-dbusmock { };
