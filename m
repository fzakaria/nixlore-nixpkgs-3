From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.withings-api: drop
Date: Fri, 25 Dec 2026 01:12:09 +0000
Message-ID: <607097.patch.9ae8cda7753d@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/9ae8cda7753d2b7bc10435b0ab6de3daf86203d9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/withings-api/default.nix   | 57 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/development/python-modules/withings-api/default.nix

diff --git a/pkgs/development/python-modules/withings-api/default.nix b/pkgs/development/python-modules/withings-api/default.nix
deleted file mode 100644
index 60e4efc65ceb..000000000000
--- a/pkgs/development/python-modules/withings-api/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  arrow,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pydantic,
-  pytest-cov-stub,
-  pytestCheckHook,
-  requests-oauthlib,
-  responses,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "withings-api";
-  version = "2.4.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "vangorra";
-    repo = "python_withings_api";
-    tag = version;
-    hash = "sha256-8cOLHYnodPGk1b1n6xbVyW2iju3cG6MgnzYTKDsP/nw=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'requests-oauth = ">=0.4.1"' '''
-  '';
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    arrow
-    requests-oauthlib
-    typing-extensions
-    pydantic
-  ];
-
-  nativeCheckInputs = [
-    pytest-cov-stub
-    pytestCheckHook
-    responses
-  ];
-
-  pythonImportsCheck = [ "withings_api" ];
-
-  meta = {
-    description = "Library for the Withings Health API";
-    homepage = "https://github.com/vangorra/python_withings_api";
-    changelog = "https://github.com/vangorra/python_withings_api/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kittywitch ];
-    broken = lib.versionAtLeast pydantic.version "2";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2e4cfe18efe7..73bb6953bed3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -1002,6 +1002,7 @@ mapAliases {
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
   wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
   whois = throw "'whois' has been removed because it is no longer supported upstream. Consider using whoisdomain instead."; # Added 2026-11-14
+  withings-api = throw "'withings-api' was removed because Home Assistant now uses 'aiowithings'"; # added 2026-12-24
   worldengine = throw "worldengine has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   WSME = throw "'WSME' has been renamed to/replaced by 'wsme'"; # Converted to throw 2025-10-29
   wxPython_4_2 = throw "'wxPython_4_2' has been renamed to/replaced by 'wxpython'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd5331307a2d..e4f2f244df81 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23049,8 +23049,6 @@ self: super: with self; {
 
   wirerope = callPackage ../development/python-modules/wirerope { };
 
-  withings-api = callPackage ../development/python-modules/withings-api { };
-
   withings-sync = callPackage ../development/python-modules/withings-sync { };
 
   wktutils = callPackage ../development/python-modules/wktutils { };
