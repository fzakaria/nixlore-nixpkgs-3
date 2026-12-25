From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.btlewrap: drop
Date: Fri, 25 Dec 2026 01:10:51 +0000
Message-ID: <607097.patch.477dd5d46314@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/477dd5d463141a44fd3c3d3b8914981e4d3997bd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/btlewrap/default.nix       | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/btlewrap/default.nix

diff --git a/pkgs/development/python-modules/btlewrap/default.nix b/pkgs/development/python-modules/btlewrap/default.nix
deleted file mode 100644
index b0d91e996dfe..000000000000
--- a/pkgs/development/python-modules/btlewrap/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  bluepy,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "btlewrap";
-  version = "0.1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ChristianKuehnel";
-    repo = "btlewrap";
-    tag = "v${version}";
-    hash = "sha256-cjPj+Uw/L9kq/BbxlnOCJtaBcnf9VOJKN2NJ3cmKe6U=";
-  };
-
-  build-system = [ setuptools ];
-
-  optional-dependencies = {
-    bluepy = [ bluepy ];
-  };
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTestPaths = [
-    # Require optional dependencies or hardware
-    "test/unit_tests/test_bluepy.py"
-    "test/unit_tests/test_pygatt.py"
-    "test/integration_tests/"
-    "test/unit_tests/test_available_backends.py"
-  ];
-
-  pythonImportsCheck = [ "btlewrap" ];
-
-  meta = {
-    description = "Wrapper around different bluetooth low energy backends";
-    homepage = "https://github.com/ChristianKuehnel/btlewrap";
-    changelog = "https://github.com/ChristianKuehnel/btlewrap/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8b04dff4ad88..14fb997ef218 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -176,6 +176,7 @@ mapAliases {
   bt-proximity = throw "'bt-proximity' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   bt_proximity = throw "'bt_proximity' has been renamed to/replaced by 'bt-proximity'"; # Converted to throw 2025-10-29
   btchip = throw "'btchip' has been renamed to/replaced by 'btchip-python'"; # Converted to throw 2025-10-29
+  btlewrap = throw "'btlewrap' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   BTrees = throw "'BTrees' has been renamed to/replaced by 'btrees'"; # Converted to throw 2025-10-29
   btsmarthub_devicelist = throw "'btsmarthub_devicelist' has been renamed to/replaced by 'btsmarthub-devicelist'"; # Converted to throw 2025-10-29
   bugzilla = throw "'bugzilla' has been renamed to/replaced by 'python-bugzilla'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6b7278d6d92..f7b826c70320 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2766,8 +2766,6 @@ self: super: with self; {
 
   bthomehub5-devicelist = callPackage ../development/python-modules/bthomehub5-devicelist { };
 
-  btlewrap = callPackage ../development/python-modules/btlewrap { };
-
   btrees = callPackage ../development/python-modules/btrees { };
 
   btrfs = callPackage ../development/python-modules/btrfs { };
