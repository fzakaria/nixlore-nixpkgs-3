From: "Leo Vasanko" <git@vasanko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parse-torrent-title: init at 2.8.2
Date: Mon, 28 Dec 2026 22:13:27 +0000
Message-ID: <608690.patch.96a1391ae4bb@nixpkgs.nixlore.dev>
In-Reply-To: <608690@nixpkgs.nixlore.dev>
References: <608690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608690/commits/96a1391ae4bbdbccb210e2e00b63b4f342694476
X-GitHub-Login: LeoVasanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../parse-torrent-title/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/parse-torrent-title/default.nix

diff --git a/pkgs/development/python-modules/parse-torrent-title/default.nix b/pkgs/development/python-modules/parse-torrent-title/default.nix
new file mode 100644
index 000000000000..4dc25e41ec3c
--- /dev/null
+++ b/pkgs/development/python-modules/parse-torrent-title/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "parse-torrent-title";
+  version = "2.8.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "parse_torrent_title";
+    inherit version;
+    hash = "sha256-/DXI6Ekb9dzppGZxMAMBOyo6J2dHkvxk46Q+t8Sy2AU=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Test data generator
+  disabledTestPaths = [ "tests/test_generator.py" ];
+
+  pythonImportsCheck = [ "PTN" ];
+
+  meta = {
+    description = "Extract media information from torrent-like filename";
+    homepage = "https://github.com/platelminto/parse-torrent-title";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c34845ec436..aeba43858c30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13603,6 +13603,8 @@ self: super: with self; {
 
   parse-crontab = callPackage ../development/python-modules/parse-crontab { };
 
+  parse-torrent-title = callPackage ../development/python-modules/parse-torrent-title { };
+
   parse-type = callPackage ../development/python-modules/parse-type { };
 
   parsedatetime = callPackage ../development/python-modules/parsedatetime { };
