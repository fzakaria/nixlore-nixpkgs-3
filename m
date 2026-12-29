From: "Leo Vasanko" <git@vasanko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiopathlib: init at 0.7.0
Date: Tue, 29 Dec 2026 05:35:39 +0000
Message-ID: <608811.patch.a0d3f3b444fb@nixpkgs.nixlore.dev>
In-Reply-To: <608811@nixpkgs.nixlore.dev>
References: <608811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608811/commits/a0d3f3b444fb0e82fab6b72869d532b6a80da3fd
X-GitHub-Login: LeoVasanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiopathlib/default.nix     | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiopathlib/default.nix

diff --git a/pkgs/development/python-modules/aiopathlib/default.nix b/pkgs/development/python-modules/aiopathlib/default.nix
new file mode 100644
index 000000000000..b7253e71e6e8
--- /dev/null
+++ b/pkgs/development/python-modules/aiopathlib/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  aiofiles,
+  buildPythonPackage,
+  fetchFromGitHub,
+  orjson,
+  pdm-backend,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "aiopathlib";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "waketzheng";
+    repo = "aiopathlib";
+    tag = "v${version}";
+    hash = "sha256-L4kvdENJxO8mdj6WQ2k7sdNp7kD/soCMQuWb/jNibHs=";
+  };
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [ aiofiles ];
+
+  optional-dependencies = {
+    accel = [ orjson ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Requires /dev to be a mount point containing block devices.
+    "test_stat_lstat_is_sth"
+  ];
+
+  pythonImportsCheck = [ "aiopathlib" ];
+
+  meta = {
+    description = "Pathlib support for asyncio";
+    homepage = "https://github.com/waketzheng/aiopathlib";
+    changelog = "https://github.com/waketzheng/aiopathlib/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d0d2e7f7884..a3bd70d38453 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -496,6 +496,8 @@ self: super: with self; {
 
   aiooui = callPackage ../development/python-modules/aiooui { };
 
+  aiopathlib = callPackage ../development/python-modules/aiopathlib { };
+
   aiopegelonline = callPackage ../development/python-modules/aiopegelonline { };
 
   aiopg = callPackage ../development/python-modules/aiopg { };
