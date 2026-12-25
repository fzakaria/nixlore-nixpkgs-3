From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.bt-proximity: drop
Date: Fri, 25 Dec 2026 01:10:50 +0000
Message-ID: <607097.patch.546008d493d8@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/546008d493d8c8890083a62beae6288d21f1db80
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bt-proximity/default.nix   | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bt-proximity/default.nix

diff --git a/pkgs/development/python-modules/bt-proximity/default.nix b/pkgs/development/python-modules/bt-proximity/default.nix
deleted file mode 100644
index 0649d5a73937..000000000000
--- a/pkgs/development/python-modules/bt-proximity/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  pybluez,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "bt-proximity";
-  version = "0.2.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "bt_proximity";
-    inherit (finalAttrs) version;
-    hash = "sha256-+F2Ydjz/VxnYEuXfggnNUDFaLXLSh1GKAX/RtUNykXY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pybluez ];
-
-  # there are no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "bt_proximity" ];
-
-  meta = {
-    description = "Bluetooth Proximity Detection using Python";
-    homepage = "https://github.com/FrederikBolding/bluetooth-proximity";
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    license = lib.licenses.asl20;
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index aeb3b5140ee5..8b04dff4ad88 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -173,6 +173,7 @@ mapAliases {
   brother-ql = brother-ql-next; # Added 2026-08-08
   bsblan = throw "'bsblan' has been renamed to/replaced by 'python-bsblan'"; # Converted to throw 2025-10-29
   bsddb3 = throw "'bsddb3' has been removed because it was deprecated in favor of 'berkeleydb'"; # added 2026-01-20
+  bt-proximity = throw "'bt-proximity' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   bt_proximity = throw "'bt_proximity' has been renamed to/replaced by 'bt-proximity'"; # Converted to throw 2025-10-29
   btchip = throw "'btchip' has been renamed to/replaced by 'btchip-python'"; # Converted to throw 2025-10-29
   BTrees = throw "'BTrees' has been renamed to/replaced by 'btrees'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b1fd5ac2e875..c6b7278d6d92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2758,8 +2758,6 @@ self: super: with self; {
 
   bt-decode = callPackage ../development/python-modules/bt-decode { };
 
-  bt-proximity = callPackage ../development/python-modules/bt-proximity { };
-
   btchip-python = callPackage ../development/python-modules/btchip-python { };
 
   btest = callPackage ../development/python-modules/btest { };
