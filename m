From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.mcap: init at 1.7.0
Date: Thu, 14 May 2026 20:29:26 +0000
Message-ID: <520196.patch.40f6e7e4dbf9@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/40f6e7e4dbf95e031bc183cc31001fa368601aca
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260514202926.ru1wcqJuWCPr1GIhpq9j7gj_eYgJwpE_43vibkG9Brc@z>

---
 .../python-modules/mcap/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcap/default.nix

diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
new file mode 100644
index 000000000000..19d90142036b
--- /dev/null
+++ b/pkgs/development/python-modules/mcap/default.nix
@@ -0,0 +1,51 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  lib,
+  lz4,
+
+  # tests-inputs
+  pytestCheckHook,
+  zstandard,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcap";
+  version = "1.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "mcap";
+    tag = "releases/python/mcap/v${finalAttrs.version}";
+    hash = "sha256-SL0NtjWzDpYsDOIQemH88hYy5G9qHvVMh3Ct/vudt1Q=";
+    fetchLFS = true;
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python/mcap";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    lz4
+    zstandard
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "mcap" ];
+
+  meta = {
+    description = "MCAP Python library";
+    changelog = "https://github.com/foxglove/mcap/releases/tag/${finalAttrs.src.tag}";
+    downloadPage = "https://github.com/foxglove/mcap/tree/main/python/mcap";
+    homepage = "https://mcap.dev/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e7fd0811c60..5d946edd1f66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10853,6 +10853,8 @@ self: super: with self; {
 
   mbstrdecoder = callPackage ../development/python-modules/mbstrdecoder { };
 
+  mcap = callPackage ../development/python-modules/mcap { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
