From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] orca: 51.1 -> 51.2
Date: Thu, 10 Dec 2026 21:53:22 +0000
Message-ID: <600515.patch.d275c74e661c@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/d275c74e661cb108a09b856b8af2f904bd839f69
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215322.hGbDguhfi4Mxc-C_ZjAwgd4uPM2v20hAYmv4tzvivlI@z>

https://gitlab.gnome.org/GNOME/orca/-/compare/51.1...51.2
---
 .../or/orca/fix-extension-import-test.patch   | 41 +++++++++++++++++++
 pkgs/by-name/or/orca/package.nix              |  7 +++-
 2 files changed, 46 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/or/orca/fix-extension-import-test.patch

diff --git a/pkgs/by-name/or/orca/fix-extension-import-test.patch b/pkgs/by-name/or/orca/fix-extension-import-test.patch
new file mode 100644
index 000000000000..42d6868cd0e8
--- /dev/null
+++ b/pkgs/by-name/or/orca/fix-extension-import-test.patch
@@ -0,0 +1,41 @@
+From 1f039b906e1a446b9203e2b01d1322322f31c901 Mon Sep 17 00:00:00 2001
+From: Tom Hunze <dev@thunze.de>
+Date: Sun, 20 Dec 2026 15:18:51 +0100
+Subject: [PATCH] Fix TestExtensionImport when dependencies are provided via
+ PYTHONPATH
+
+The Python dependencies required to execute the tests may be provided
+via `PYTHONPATH` instead of being installed at a fixed location. This
+patch sets the `PYTHONPATH` provided to the subprocess spawned in the
+`test_extension_can_be_imported_first` test such that it extends
+the `PYTHONPATH` from the test environment instead of replacing it.
+This allows the spawned process to find the required modules, such as
+`gi`, when they are provided via `PYTHONPATH` in the test environment.
+---
+ tests/unit_tests/test_extension.py | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/tests/unit_tests/test_extension.py b/tests/unit_tests/test_extension.py
+index 33c02a919..1132b1ac6 100644
+--- a/tests/unit_tests/test_extension.py
++++ b/tests/unit_tests/test_extension.py
+@@ -518,12 +518,15 @@ import orca.extension
+         """Test orca.extension can be the first Orca module imported."""
+ 
+         src_dir = Path(__file__).resolve().parents[2] / "src"
++        pythonpath = os.environ.get("PYTHONPATH")
++        pythonpath = f"{src_dir}{os.pathsep}{pythonpath}" if pythonpath else str(src_dir)
++
+         result = subprocess.run(
+             [sys.executable, "-c", self._IMPORT_EXTENSION_FIRST],
+             capture_output=True,
+             check=False,
+             cwd=tmp_path,
+-            env={**os.environ, "PYTHONPATH": str(src_dir)},
++            env={**os.environ, "PYTHONPATH": pythonpath},
+             text=True,
+         )
+         assert result.returncode == 0, result.stderr
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 007a9676d271..8339cc82a7b3 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -34,13 +34,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "orca";
-  version = "51.1";
+  version = "51.2";
 
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/orca/${lib.versions.major finalAttrs.version}/orca-${finalAttrs.version}.tar.xz";
-    hash = "sha256-IoKTlEdOn95/3UawOpjJqY61lRBrIftxr9vi+CQ2B3s=";
+    hash = "sha256-UFHISiiS2A3th2QE27cSt9v3uSdu5W/t/99m30Dw4tI=";
   };
 
   patches = [
@@ -48,6 +48,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       pgrep = "${procps}/bin/pgrep";
       xkbcomp = "${xkbcomp}/bin/xkbcomp";
     })
+
+    # Upstream MR: https://gitlab.gnome.org/GNOME/orca/-/merge_requests/312
+    ./fix-extension-import-test.patch
   ];
 
   cargoRoot = "subprojects/mathcat-py";
