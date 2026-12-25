From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.travispy: drop
Date: Fri, 25 Dec 2026 01:12:02 +0000
Message-ID: <607097.patch.bed9552f8cb8@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/bed9552f8cb8729dbd7712b8f72587f94b954655
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/travispy/default.nix       | 56 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/travispy/default.nix

diff --git a/pkgs/development/python-modules/travispy/default.nix b/pkgs/development/python-modules/travispy/default.nix
deleted file mode 100644
index d8d6cbe96baa..000000000000
--- a/pkgs/development/python-modules/travispy/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  requests,
-  pytestCheckHook,
-  pytest-rerunfailures,
-}:
-
-buildPythonPackage rec {
-  pname = "travispy";
-  version = "0.3.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "menegazzo";
-    repo = "travispy";
-    tag = "v${version}";
-    hash = "sha256-jYuRaKtoWaWq6QWinXnuBfqanTCMibouwwWHfcmioGo=";
-  };
-
-  postPatch = ''
-    # Fix deprecated pytest configuration
-    substituteInPlace setup.cfg \
-      --replace-fail "[pytest]" "[tool:pytest]"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-rerunfailures
-  ];
-
-  tests = [
-    "travispy/_tests/"
-  ];
-
-  # Skip tests that require network access
-  disabledTests = [
-    "test_not_authenticated"
-  ];
-
-  pythonImportsCheck = [ "travispy" ];
-
-  meta = {
-    description = "Python API for Travis CI";
-    homepage = "https://github.com/menegazzo/travispy";
-    changelog = "https://github.com/menegazzo/travispy/releases/tag/v${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 28331261d376..427853368742 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -950,6 +950,7 @@ mapAliases {
   torrent_parser = throw "'torrent_parser' has been renamed to/replaced by 'torrent-parser'"; # Converted to throw 2025-10-29
   tqdm-multiprocess = throw "'tqdm-multiprocess' has been removed because it was unused"; # Added 2026-10-08
   tracing = throw "'tracing' has been removed because its source code has been removed"; # Added 2025-12-17
+  travispy = throw "'travispy' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   treeo = throw "treeo has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
   treex = throw "treex has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
   trezor_agent = throw "'trezor_agent' has been renamed to/replaced by 'trezor-agent'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68419485a438..8646678289ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21462,8 +21462,6 @@ self: super: with self; {
 
   transmission-rpc = callPackage ../development/python-modules/transmission-rpc { };
 
-  travispy = callPackage ../development/python-modules/travispy { };
-
   trayer = callPackage ../development/python-modules/trayer { };
 
   trectools = callPackage ../development/python-modules/trectools { };
