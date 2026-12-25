From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.pymfy: drop
Date: Fri, 25 Dec 2026 01:11:30 +0000
Message-ID: <607097.patch.64468efb9e9b@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/64468efb9e9b6cbd01bb22a3ef7f6bfd2162cd44
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymfy/default.nix          | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pymfy/default.nix

diff --git a/pkgs/development/python-modules/pymfy/default.nix b/pkgs/development/python-modules/pymfy/default.nix
deleted file mode 100644
index 556b2ded1967..000000000000
--- a/pkgs/development/python-modules/pymfy/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  httpretty,
-  poetry-core,
-  pytestCheckHook,
-  requests,
-  requests-oauthlib,
-}:
-
-buildPythonPackage rec {
-  pname = "pymfy";
-  version = "0.11.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tetienne";
-    repo = "somfy-open-api";
-    tag = "v${version}";
-    hash = "sha256-G/4aBtsN20QtQnMiBBQWg0mqrmR8FuU2f9g77qvk8nI=";
-  };
-
-  pythonRelaxDeps = [ "requests-oauthlib" ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    requests
-    requests-oauthlib
-  ];
-
-  nativeCheckInputs = [
-    httpretty
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "pymfy" ];
-
-  meta = {
-    description = "Python client for the Somfy Open API";
-    homepage = "https://github.com/tetienne/somfy-open-api";
-    changelog = "https://github.com/tetienne/somfy-open-api/releases/tag/v${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9127b647ddbb..4d0b59d15aa4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -682,6 +682,7 @@ mapAliases {
   pymc3 = throw "'pymc3' has been renamed to/replaced by 'pymc'"; # Converted to throw 2025-10-29
   pymedio = throw "pymedio was removed, as it is archived since 2025 in upstream. The modules 'dicom-numpy' and 'simpleitk' can be used as alternatives."; # added 2026-09-11
   pymelcloud = throw "'pymelcloud' has been renamed to/replaced by 'python-melcloud'"; # Converted to throw 2025-10-29
+  pymfy = throw "'pymfy' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   pymsteams = throw "'pymsteams' was removed because API used was discontinued"; # Added 2026-06-04
   pymvglive = throw "'pymvglive' has been removed because it was unmaintained upstream and non-functional due to API changes"; # added 2026-06-10
   PyMVGLive = throw "'PyMVGLive' has been renamed to/replaced by 'pymvglive'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9515a7138f76..cf4b7587d24a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15826,8 +15826,6 @@ self: super: with self; {
 
   pymetno = callPackage ../development/python-modules/pymetno { };
 
-  pymfy = callPackage ../development/python-modules/pymfy { };
-
   pymicro-vad = callPackage ../development/python-modules/pymicro-vad { };
 
   pymicrobot = callPackage ../development/python-modules/pymicrobot { };
