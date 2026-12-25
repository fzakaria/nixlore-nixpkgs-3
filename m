From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.click-datetime: drop
Date: Fri, 25 Dec 2026 01:10:53 +0000
Message-ID: <607097.patch.204f839b5a2e@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/204f839b5a2e9996e5b3513f39794857ca7a8fbd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click-datetime/default.nix | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/click-datetime/default.nix

diff --git a/pkgs/development/python-modules/click-datetime/default.nix b/pkgs/development/python-modules/click-datetime/default.nix
deleted file mode 100644
index 5569bfddbb29..000000000000
--- a/pkgs/development/python-modules/click-datetime/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  poetry-core,
-  click,
-}:
-
-buildPythonPackage rec {
-  pname = "click-datetime";
-  version = "0.4.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "click_datetime";
-    inherit version;
-    hash = "sha256-nzXtP6sT9VMiHOjFqJXlGF1zYJk8Ud1/hii5tPY2kws=";
-  };
-
-  build-system = [ poetry-core ];
-
-  pythonRemoveDeps = [ "wheel" ];
-
-  dependencies = [ click ];
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "click_datetime" ];
-
-  meta = {
-    description = "Datetime type support for click";
-    homepage = "https://github.com/click-contrib/click-datetime";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index efc5dd362e9d..4d42ebe1f157 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -200,6 +200,7 @@ mapAliases {
   claripy = throw "'claripy' has been merged into 'angr'"; # Added 2026-09-27
   class-doc = throw "'class-doc' has been removed as its no longer used and no longer updated '"; # Added 2026-11-18
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
+  click-datetime = throw "'click-datetime' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   cmd2_4 = cmd2; # added 2026-11-14
   ColanderAlchemy = throw "'ColanderAlchemy' has been renamed to/replaced by 'colanderalchemy'"; # Converted to throw 2025-10-29
   command_runner = throw "'command_runner' has been renamed to/replaced by 'command-runner'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0916da3142d3..a68c73bdab85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3256,8 +3256,6 @@ self: super: with self; {
 
   click-configfile = callPackage ../development/python-modules/click-configfile { };
 
-  click-datetime = callPackage ../development/python-modules/click-datetime { };
-
   click-default-group = callPackage ../development/python-modules/click-default-group { };
 
   click-didyoumean = callPackage ../development/python-modules/click-didyoumean { };
