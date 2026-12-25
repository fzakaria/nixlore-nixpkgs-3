From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.python-gammu: drop
Date: Fri, 25 Dec 2026 01:11:39 +0000
Message-ID: <607097.patch.77f1746e1cee@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/77f1746e1ceefd64457e6ee883d0c5ff27cae224
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-gammu/default.nix   | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-gammu/default.nix

diff --git a/pkgs/development/python-modules/python-gammu/default.nix b/pkgs/development/python-modules/python-gammu/default.nix
deleted file mode 100644
index 602b3a122887..000000000000
--- a/pkgs/development/python-modules/python-gammu/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  #, pytestCheckHook
-  pkg-config,
-  gammu,
-}:
-
-buildPythonPackage rec {
-  pname = "python-gammu";
-  version = "3.5.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "gammu";
-    repo = "python-gammu";
-    rev = version;
-    hash = "sha256-iwmLTLab56EL7LGq+l76//w+K0xyFuVrhfwNSgg/ejk=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ gammu ];
-
-  # Check with the next release if tests could be run with pytest
-  # nativeCheckInputs = [ pytestCheckHook ];
-  # Don't run tests for now
-  doCheck = false;
-
-  pythonImportsCheck = [ "gammu" ];
-
-  meta = {
-    description = "Python bindings for Gammu";
-    homepage = "https://github.com/gammu/python-gammu/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 484287f02149..826b2d47383e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -758,6 +758,7 @@ mapAliases {
   python-duco-client = throw "'python-duco-client' was removed because Home Assistant now uses 'python-duco-connectivity'"; # added 2026-12-24
   python-etherscan-api = warnAlias "'python-etherscan-api' has been renamed to 'etherscan-python'" etherscan-python; # Added 2026-10-31
   python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
+  python-gammu = throw "'python-gammu' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
   python-jsonrpc-server = throw "python-jsonrpc-server has been removed because it was no longer used by anything"; # added 2025-11-11
   python-Levenshtein = throw "'python-Levenshtein' has been renamed to/replaced by 'levenshtein'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40960a6beb47..c0df50781086 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17253,8 +17253,6 @@ self: super: with self; {
 
   python-fx = callPackage ../development/python-modules/python-fx { };
 
-  python-gammu = callPackage ../development/python-modules/python-gammu { };
-
   python-gc100 = callPackage ../development/python-modules/python-gc100 { };
 
   python-gitlab = callPackage ../development/python-modules/python-gitlab { };
