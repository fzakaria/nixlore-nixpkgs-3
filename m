From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.pi1wire: drop
Date: Fri, 25 Dec 2026 01:11:20 +0000
Message-ID: <607097.patch.6f3b89f58906@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/6f3b89f589064ed02ea3de0abcb95c0f7bdb044b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pi1wire/default.nix        | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pi1wire/default.nix

diff --git a/pkgs/development/python-modules/pi1wire/default.nix b/pkgs/development/python-modules/pi1wire/default.nix
deleted file mode 100644
index 6795974c7a7b..000000000000
--- a/pkgs/development/python-modules/pi1wire/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "pi1wire";
-  version = "0.3.0";
-
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ushiboy";
-    repo = "pi1wire";
-    tag = "v${version}";
-    hash = "sha256-l/5w71QsAW4BvILOaLdUVvQ8xxUm1ZTzUESRFzUgtic=";
-  };
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    "test_find_all_sensors" # flaky
-  ];
-
-  pythonImportsCheck = [ "pi1wire" ];
-
-  meta = {
-    description = "1Wire Sensor Library for Raspberry PI";
-    homepage = "https://github.com/ushiboy/pi1wire";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d2381a673601..8a772d609ca3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -600,6 +600,7 @@ mapAliases {
   pep257 = throw "'pep257' has been renamed to/replaced by 'pydocstyle'"; # Converted to throw 2025-10-29
   pep517 = throw "'pep517' has been renamed to pyproject-hooks (low-level) and build (high-level)"; # Added 2026-11-02
   percol = throw "percol has been removed because it hasn't been updated since 2019"; # added 2025-05-25
+  pi1wire = throw "'pi1wire' was removed because Home Assistant now uses 'aio-ownet'"; # added 2026-12-24
   piano-transcription-inference = throw "'piano-transcription-inference' has been removed, because its upstream repo was archived in 2025."; # added 2026-08-13
   pilight = throw "'pilight' has been removed, because it is unmaintained since 2019 and the integration was removed from Home Assistant."; # added 2026-05-06
   pillow-avif-plugin = throw "'pillow-avif-plugin' has been removed because 'pillow' has native avif support since 11.3"; # added 2025-11-26
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9d2caf06d32..9bc0923d84f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13802,8 +13802,6 @@ self: super: with self; {
 
   phx-class-registry = callPackage ../development/python-modules/phx-class-registry { };
 
-  pi1wire = callPackage ../development/python-modules/pi1wire { };
-
   piccata = callPackage ../development/python-modules/piccata { };
 
   piccolo = callPackage ../development/python-modules/piccolo { };
