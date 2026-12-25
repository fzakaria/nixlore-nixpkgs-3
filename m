From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.aiooncue: drop
Date: Fri, 25 Dec 2026 01:10:39 +0000
Message-ID: <607097.patch.a7fb749e2e87@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/a7fb749e2e87ff8c0d98e0518548bb6180d45011
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiooncue/default.nix       | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiooncue/default.nix

diff --git a/pkgs/development/python-modules/aiooncue/default.nix b/pkgs/development/python-modules/aiooncue/default.nix
deleted file mode 100644
index 02f32768d0c6..000000000000
--- a/pkgs/development/python-modules/aiooncue/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "aiooncue";
-  version = "0.3.9";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bdraco";
-    repo = "aiooncue";
-    tag = version;
-    hash = "sha256-0Cdt/rUsl4OMLUTSC8WJXEiwzrhyn7JJIcVE/55LlgU=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace '"setuptools>=75.8.0"' ""
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  # Tests are out-dated
-  doCheck = false;
-
-  pythonImportsCheck = [ "aiooncue" ];
-
-  meta = {
-    description = "Module to interact with the Kohler Oncue API";
-    homepage = "https://github.com/bdraco/aiooncue";
-    changelog = "https://github.com/bdraco/aiooncue/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 82ee792d991b..11fcaddbd4f5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -90,6 +90,7 @@ mapAliases {
   aiolifx-effects = throw "'aiolifx-effects' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
   aiolifx-themes = throw "'aiolifx-themes' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
   aionanoleaf = throw "'aionanoleaf' was removed because Home Assistant now uses 'aionanoleaf2'"; # added 2026-12-24
+  aiooncue = throw "'aiooncue' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59efc760ff80..7d5b1b21f847 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -470,8 +470,6 @@ self: super: with self; {
 
   aionut = callPackage ../development/python-modules/aionut { };
 
-  aiooncue = callPackage ../development/python-modules/aiooncue { };
-
   aioonkyo = callPackage ../development/python-modules/aioonkyo { };
 
   aioopenexchangerates = callPackage ../development/python-modules/aioopenexchangerates { };
