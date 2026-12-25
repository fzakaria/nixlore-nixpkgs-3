From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.xboxapi: drop
Date: Fri, 25 Dec 2026 01:12:10 +0000
Message-ID: <607097.patch.9ed182d311ea@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/9ed182d311eaff127f9b1bf196faae456b33ba17
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xboxapi/default.nix        | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/xboxapi/default.nix

diff --git a/pkgs/development/python-modules/xboxapi/default.nix b/pkgs/development/python-modules/xboxapi/default.nix
deleted file mode 100644
index 13a3d9d1ecfb..000000000000
--- a/pkgs/development/python-modules/xboxapi/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "xboxapi";
-  version = "2.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mKeRix";
-    repo = "xboxapi-python";
-    tag = version;
-    hash = "sha256-rX3lrXzUYqyRyI89fbCEEMevTdi5SBgSp8XxSanasII=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "xboxapi" ];
-
-  meta = {
-    description = "Python XBOX One API wrapper";
-    homepage = "https://github.com/mKeRix/xboxapi-python";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 73bb6953bed3..8976d2b3e1e4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -1009,6 +1009,7 @@ mapAliases {
   x11_hash = throw "'x11_hash' has been renamed to/replaced by 'x11-hash'"; # Converted to throw 2025-10-29
   xapp = throw "'xapp' has been renamed to/replaced by 'python-xapp'"; # Converted to throw 2025-10-29
   xbox-webapi = throw "xbox-webapi was removed because Home Assistant switched to python-xbox"; # added 2025-12-03
+  xboxapi = throw "'xboxapi' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   xcaplib = warnAlias "'xcaplib' has been renamed to/replaced by 'python3-xcaplib'" python3-xcaplib; # added 2026-10-21
   xlib = python-xlib; # added 2026-06-21
   XlsxWriter = throw "'XlsxWriter' has been renamed to/replaced by 'xlsxwriter'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4f2f244df81..9519f5a193b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23157,8 +23157,6 @@ self: super: with self; {
 
   xattr = callPackage ../development/python-modules/xattr { };
 
-  xboxapi = callPackage ../development/python-modules/xboxapi { };
-
   xcffib = callPackage ../development/python-modules/xcffib { };
 
   xclim = callPackage ../development/python-modules/xclim { };
