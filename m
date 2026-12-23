From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3Packages.pyamplipi: init at 0.4.12
Date: Wed, 23 Dec 2026 16:08:13 +0000
Message-ID: <606534.patch.e91481addf01@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/e91481addf0172b7d91387288dcbb40b40bb3350
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160813.TQl_oLP2hEg4Xrhc6v95XZeg7CrIaiXNe-isMk3uT-s@z>

---
 .../python-modules/pyamplipi/default.nix      | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyamplipi/default.nix

diff --git a/pkgs/development/python-modules/pyamplipi/default.nix b/pkgs/development/python-modules/pyamplipi/default.nix
new file mode 100644
index 000000000000..c32a9aa2b808
--- /dev/null
+++ b/pkgs/development/python-modules/pyamplipi/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  pydantic,
+  python-dotenv,
+  pyyaml,
+  requests,
+  setuptools,
+  tabulate,
+  urllib3,
+  validators,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyamplipi";
+  version = "0.4.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-cckipWc0+NxY6TdCHPfzNAkwlSh7w+yziTdu+YM7FP0=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace-fail 'argparse>=1.4.0' "" \
+      --replace-fail 'setuptools>=60.5.0' ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+    python-dotenv
+    pyyaml
+    requests
+    tabulate
+    urllib3
+    validators
+  ];
+
+  doCheck = false; # no tests in the sdist
+  pythonImportsCheck = [ "pyamplipi.amplipi" ];
+
+  meta = {
+    description = "Python API for the AmpliPi multi-zone audio controller";
+    homepage = "https://github.com/brianhealey/pyamplipi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tebriel ];
+    mainProgram = "pyamplipi";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cf933c96562..d8ac889c1189 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14850,6 +14850,8 @@ self: super: with self; {
 
   pyaml-env = callPackage ../development/python-modules/pyaml-env { };
 
+  pyamplipi = callPackage ../development/python-modules/pyamplipi { };
+
   pyanglianwater = callPackage ../development/python-modules/pyanglianwater { };
 
   pyannotate = callPackage ../development/python-modules/pyannotate { };
