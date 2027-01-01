From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.pyipp: drop
Date: Fri, 01 Jan 2027 23:22:44 +0000
Message-ID: <610352.patch.5b077ac9c04b@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/5b077ac9c04b98161e50fd85b768d23c59f0066e
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyipp/default.nix          | 64 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 66 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyipp/default.nix

diff --git a/pkgs/development/python-modules/pyipp/default.nix b/pkgs/development/python-modules/pyipp/default.nix
deleted file mode 100644
index 47ddb9033b3f..000000000000
--- a/pkgs/development/python-modules/pyipp/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  aiohttp,
-  aresponses,
-  awesomeversion,
-  backoff,
-  buildPythonPackage,
-  deepmerge,
-  fetchFromGitHub,
-  poetry-core,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytestCheckHook,
-  syrupy,
-  yarl,
-}:
-
-buildPythonPackage rec {
-  pname = "pyipp";
-  version = "0.17.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ctalkington";
-    repo = "python-ipp";
-    tag = version;
-    hash = "sha256-YlIc/FNM3SdYQj0DN0if3R7h0383V5CHGpD7FHErWhA=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
-  '';
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    aiohttp
-    awesomeversion
-    backoff
-    deepmerge
-    yarl
-  ];
-
-  nativeCheckInputs = [
-    aresponses
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-    syrupy
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  pythonImportsCheck = [ "pyipp" ];
-
-  meta = {
-    changelog = "https://github.com/ctalkington/python-ipp/releases/tag/${version}";
-    description = "Asynchronous Python client for Internet Printing Protocol (IPP)";
-    homepage = "https://github.com/ctalkington/python-ipp";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d22e248738da..c62ce3a9da40 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -620,6 +620,7 @@ mapAliases {
   pyialarm = throw "'pyialarm' has been removed because it was unmaintained and Home Assistant switched to pyasyncialarm"; # Added 2026-11-06
   pyialarmxr = throw "'pyialarmxr' has been renamed to/replaced by 'pyialarmxr-homeassistant'"; # Converted to throw 2025-10-29
   PyICU = throw "'PyICU' has been renamed to/replaced by 'pyicu'"; # Converted to throw 2025-10-29
+  pyipp = throw "'pyipp' was removed because Home Assistant switched to 'aioipp'"; # added 2026-12-30
   pyitachip2ir = throw "'pyitachip2ir' has been removed in favor of 'pyitachip2ir2'"; # Added 2026-10-31
   PyLD = throw "'PyLD' has been renamed to/replaced by 'pyld'"; # Converted to throw 2025-10-29
   pyliblo = throw "pyliblo is unmaintained upstream and was removed from nixpkgs. Please use pyliblo3 instead"; # added 2025-06-23
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13e8638d6576..84e2e5630f81 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15672,8 +15672,6 @@ self: super: with self; {
 
   pyipma = callPackage ../development/python-modules/pyipma { };
 
-  pyipp = callPackage ../development/python-modules/pyipp { };
-
   pyipv8 = callPackage ../development/python-modules/pyipv8 { };
 
   pyiqvia = callPackage ../development/python-modules/pyiqvia { };
