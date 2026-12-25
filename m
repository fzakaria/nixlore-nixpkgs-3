From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.beacontools: drop
Date: Fri, 25 Dec 2026 01:10:45 +0000
Message-ID: <607097.patch.8c6d16cf33e6@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/8c6d16cf33e6c6bd2d362208a97dbe18c8400a39
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beacontools/default.nix    | 53 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/beacontools/default.nix

diff --git a/pkgs/development/python-modules/beacontools/default.nix b/pkgs/development/python-modules/beacontools/default.nix
deleted file mode 100644
index 8e6315db900f..000000000000
--- a/pkgs/development/python-modules/beacontools/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  ahocorapy,
-  buildPythonPackage,
-  construct,
-  fetchFromGitHub,
-  lib,
-  pybluez,
-  pytestCheckHook,
-  setuptools,
-  stdenv,
-}:
-
-buildPythonPackage rec {
-  pname = "beacontools";
-  version = "2.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "citruz";
-    repo = "beacontools";
-    tag = "v${version}";
-    hash = "sha256-3a/HDssOqIfReSijRvmiXwuZjvWLJfDaDyUdA2vv/jA=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonRelaxDeps = [
-    "ahocorapy"
-  ];
-
-  dependencies = [
-    ahocorapy
-    construct
-  ];
-
-  optional-dependencies = {
-    scan = lib.optionals stdenv.hostPlatform.isLinux [ pybluez ];
-  };
-
-  pythonImportsCheck = [ "beacontools" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  meta = {
-    changelog = "https://github.com/citruz/beacontools/releases/tag/${src.tag}";
-    description = "Python library for working with various types of Bluetooth LE Beacons";
-    homepage = "https://github.com/citruz/beacontools";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3442e94bef41..871fcd7dbebd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -148,6 +148,7 @@ mapAliases {
   basedtyping = throw "basedtyping has been deprecated by upstream."; # added 2026-02-03
   basewood-av = throw "'basewood-av' has been removed due to being archived upstream and unused"; # added 2025-11-26
   bash_kernel = throw "'bash_kernel' has been renamed to/replaced by 'bash-kernel'"; # Converted to throw 2025-10-29
+  beacontools = throw "'beacontools' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   beancount_docverif = throw "'beancount_docverif' has been renamed to/replaced by 'beancount-docverif'"; # Converted to throw 2025-10-29
   beets-stable = lib.warn "beets-stable was aliased to beets, since upstream releases are frequent nowadays" self.beets; # added 2025-10-16
   beets-unstable = lib.warn "beets-unstable was aliased to beets, since upstream releases are frequent nowadays" self.beets; # added 2025-10-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0d69f129e68..d797a640e2a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2299,8 +2299,6 @@ self: super: with self; {
 
   bdffont = callPackage ../development/python-modules/bdffont { };
 
-  beacontools = callPackage ../development/python-modules/beacontools { };
-
   beaker = callPackage ../development/python-modules/beaker { };
 
   beancount = callPackage ../development/python-modules/beancount { };
