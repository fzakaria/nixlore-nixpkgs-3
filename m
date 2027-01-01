From: "Henzo Hanz" <158241093+Henzo-Hanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.desktop-entry-lib: 3.1 -> 5.0
Date: Fri, 01 Jan 2027 00:53:16 +0000
Message-ID: <610005.patch.eaf6e541f9f5@nixpkgs.nixlore.dev>
In-Reply-To: <610005@nixpkgs.nixlore.dev>
References: <610005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610005/commits/eaf6e541f9f524db40b0d796d9940088f640a69b
X-GitHub-Login: Henzo-Hanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktop-entry-lib/default.nix             | 39 +++++++++++++++++--
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/desktop-entry-lib/default.nix b/pkgs/development/python-modules/desktop-entry-lib/default.nix
index 17f3a3cae32a..7d27053e28b9 100644
--- a/pkgs/development/python-modules/desktop-entry-lib/default.nix
+++ b/pkgs/development/python-modules/desktop-entry-lib/default.nix
@@ -4,11 +4,14 @@
   pytestCheckHook,
   fetchFromCodeberg,
   setuptools,
+  jeepney,
+  pyfakefs,
+  pytest-subtests,
 }:
 
 buildPythonPackage rec {
   pname = "desktop-entry-lib";
-  version = "3.1";
+  version = "5.0";
   pyproject = true;
 
   # We could use fetchPypi, but then the tests won't run
@@ -16,11 +19,41 @@ buildPythonPackage rec {
     owner = "JakobDev";
     repo = "desktop-entry-lib";
     rev = version;
-    hash = "sha256-+c+FuLv88wc4yVw3iyFFtfbocnWzTCIe2DS0SWoj+VI=";
+    hash = "sha256-RRob8VFqx/UZrf/dIm9c+mfJm9VK0XCPdvdUnTEm2DQ=";
   };
 
   nativeBuildInputs = [ setuptools ];
-  nativeCheckInputs = [ pytestCheckHook ];
+
+  optional-dependencies = {
+    xdg-desktop-portal = [ jeepney ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    jeepney
+    pyfakefs
+    pytest-subtests
+  ];
+
+  # upstream's pytest addopts require pytest-cov and coverage report
+  # generation, neither of which is needed to run the test suite
+  pytestFlags = [
+    "-o"
+    "addopts="
+    # the pyfakefs-based test_get_command in test_entry.py is deselected
+    # here so the plain test_get_command in test_action.py still runs
+    "--deselect"
+    "tests/test_entry.py::test_get_command"
+  ];
+
+  # pyfakefs-based tests terminate the builder in the nix sandbox;
+  # they pass outside of it
+  disabledTests = [
+    "test_get_icon_path"
+    "test_load_autostart"
+    "test_get_xdg_data_dirs"
+  ];
+
   pythonImportsCheck = [ "desktop_entry_lib" ];
 
   meta = {
