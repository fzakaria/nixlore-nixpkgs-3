From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.pyeight: drop
Date: Fri, 25 Dec 2026 01:11:28 +0000
Message-ID: <607097.patch.ae189679d930@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/ae189679d930d0d0690370a64c9eca680eebe607
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyeight/default.nix        | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyeight/default.nix

diff --git a/pkgs/development/python-modules/pyeight/default.nix b/pkgs/development/python-modules/pyeight/default.nix
deleted file mode 100644
index c176bf52a759..000000000000
--- a/pkgs/development/python-modules/pyeight/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  aiohttp,
-  async-timeout,
-  buildPythonPackage,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage rec {
-  pname = "pyeight";
-  version = "0.3.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "mezz64";
-    repo = "pyEight";
-    rev = version;
-    hash = "sha256-JYmhEZQw11qPNV2jZhP+0VFb387kNom70R3C13PM7kc=";
-  };
-
-  propagatedBuildInputs = [
-    aiohttp
-    async-timeout
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyeight" ];
-
-  meta = {
-    description = "Python library to interface with the Eight Sleep API";
-    homepage = "https://github.com/mezz64/pyEight";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ed403a2ee3f6..a8397680e912 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -654,6 +654,7 @@ mapAliases {
   pydevccu = throw "'pydevccu' has been removed because aiohomematic replaced it with 'godevccu'"; # added 2026-11-29
   pydns = throw "'pydns' has been renamed to/replaced by 'py3dns'"; # Converted to throw 2025-10-29
   pyechonest = throw "pyechonest was removed because it was broken and unmaintained"; # added 2025-08-26
+  pyeight = throw "'pyeight' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   pyeiscp = throw "'pyeiscp' was removed because it was an unmaintained leaf package."; # added 2026-01-22
   pyembroidery = throw "'pyembroidery' was removed because the only consumer Ink/Stitch switched to 'pystitch'"; # added 2026-09-19
   pyezviz = throw "pyeziz has been removed in favor of pyevizapi, where development continues"; # added 2025-06-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c06e56a0720b..98d11b5d187a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15210,8 +15210,6 @@ self: super: with self; {
 
   pyegps = callPackage ../development/python-modules/pyegps { };
 
-  pyeight = callPackage ../development/python-modules/pyeight { };
-
   pyelectra = callPackage ../development/python-modules/pyelectra { };
 
   pyelftools = callPackage ../development/python-modules/pyelftools { };
