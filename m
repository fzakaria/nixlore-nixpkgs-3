From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.pydeako: drop
Date: Fri, 25 Dec 2026 01:11:27 +0000
Message-ID: <607097.patch.634243063506@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/634243063506286a2b4d0c19b8adf1ffc33831f1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydeako/default.nix        | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pydeako/default.nix

diff --git a/pkgs/development/python-modules/pydeako/default.nix b/pkgs/development/python-modules/pydeako/default.nix
deleted file mode 100644
index cde338ad4377..000000000000
--- a/pkgs/development/python-modules/pydeako/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  mock,
-  pytest-asyncio,
-  pytest9_0CheckHook,
-  setuptools,
-  zeroconf,
-}:
-
-buildPythonPackage rec {
-  pname = "pydeako";
-  version = "0.6.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DeakoLights";
-    repo = "pydeako";
-    tag = version;
-    hash = "sha256-GEYuVKE3DOXJzCqTW2Ngoi6l0e4JvE9lUnZtjrNXTVk=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ zeroconf ];
-
-  # Module has no tests
-  #doCheck = false;
-
-  nativeCheckInputs = [
-    mock
-    pytest-asyncio
-    pytest9_0CheckHook
-  ];
-
-  pythonImportsCheck = [ "pydeako" ];
-
-  meta = {
-    description = "Module used to discover and communicate with Deako devices over the network locally";
-    homepage = "https://github.com/DeakoLights/pydeako";
-    changelog = "https://github.com/DeakoLights/pydeako/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index acfaaafe1f25..ed403a2ee3f6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -650,6 +650,7 @@ mapAliases {
   pyclimacell = throw "'pyclimacell' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   pycrc = throw "'pycrc' has been removed because its source is unavailable"; # Added 2025-12-22
   pycxx = cxx; # Added 2026-10-31
+  pydeako = throw "'pydeako' was removed because Home Assistant now uses 'pydeako-community'"; # added 2026-12-24
   pydevccu = throw "'pydevccu' has been removed because aiohomematic replaced it with 'godevccu'"; # added 2026-11-29
   pydns = throw "'pydns' has been renamed to/replaced by 'py3dns'"; # Converted to throw 2025-10-29
   pyechonest = throw "pyechonest was removed because it was broken and unmaintained"; # added 2025-08-26
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89cf0fe42b40..c06e56a0720b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15092,8 +15092,6 @@ self: super: with self; {
 
   pydbus = callPackage ../development/python-modules/pydbus { };
 
-  pydeako = callPackage ../development/python-modules/pydeako { };
-
   pydeako-community = callPackage ../development/python-modules/pydeako-community { };
 
   pydeck = callPackage ../development/python-modules/pydeck { };
