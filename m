From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.extra-platforms: init at 14.0.1
Date: Thu, 02 Apr 2026 22:12:01 +0000
Message-ID: <506145.patch.986404fd1f0c@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145/commits/986404fd1f0c98c31f16fc8a19fae5d932c05d2c
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260402221201.m-CaXUNCMUAQd-jm6Ep8cLHzn4DT1zaj-gbow0WcZKk@z>

---
 .../extra-platforms/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/extra-platforms/default.nix

diff --git a/pkgs/development/python-modules/extra-platforms/default.nix b/pkgs/development/python-modules/extra-platforms/default.nix
new file mode 100644
index 000000000000..e4d244042249
--- /dev/null
+++ b/pkgs/development/python-modules/extra-platforms/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "extra-platforms";
+  version = "14.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kdeldycke";
+    repo = "extra-platforms";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y8LFZtkhEdXk7Ueohb//WbSxswoR+L9aTxe0IeM5hn8=";
+  };
+
+  build-system = [ uv-build ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Tests marked ``network`` reach out to PyPI; the build sandbox has no
+  # system TLS CA bundle.
+  disabledTestMarks = [ "network" ];
+
+  # tests/test_trait.py imports click_extra, which depends on this package, so
+  # the suite cannot run at build time without a cycle. Nothing else in the
+  # module is reachable, pytest failing at collection.
+  disabledTestPaths = [ "tests/test_trait.py" ];
+
+  pythonImportsCheck = [ "extra_platforms" ];
+
+  meta = {
+    description = "Detect platforms, architectures and OS families";
+    homepage = "https://github.com/kdeldycke/extra-platforms";
+    changelog = "https://github.com/kdeldycke/extra-platforms/blob/v${finalAttrs.version}/changelog.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kdeldycke ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0afd5cb7c0d1..4e42c567c975 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5925,6 +5925,8 @@ self: super: with self; {
 
   extension-helpers = callPackage ../development/python-modules/extension-helpers { };
 
+  extra-platforms = callPackage ../development/python-modules/extra-platforms { };
+
   extra-streamlit-components =
     callPackage ../development/python-modules/extra-streamlit-components
       { };
