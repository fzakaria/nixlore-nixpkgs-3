From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.skybellpy: drop
Date: Fri, 25 Dec 2026 01:11:54 +0000
Message-ID: <607097.patch.77d5802fe2ae@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/77d5802fe2ae8ddf0f3c80beee770807943e7711
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skybellpy/default.nix      | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/skybellpy/default.nix

diff --git a/pkgs/development/python-modules/skybellpy/default.nix b/pkgs/development/python-modules/skybellpy/default.nix
deleted file mode 100644
index 8d610327ca09..000000000000
--- a/pkgs/development/python-modules/skybellpy/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  colorlog,
-  fetchFromGitHub,
-  pytest-sugar,
-  pytest-timeout,
-  pytestCheckHook,
-  pythonAtLeast,
-  requests,
-  requests-mock,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "skybellpy";
-  version = "0.6.3";
-  pyproject = true;
-
-  # Still uses distrutils, https://github.com/MisterWil/skybellpy/issues/22
-  disabled = pythonAtLeast "3.12";
-
-  src = fetchFromGitHub {
-    owner = "MisterWil";
-    repo = "skybellpy";
-    tag = "v${version}";
-    hash = "sha256-/+9KYxXYTN0T6PoccAA/pwdwWqOzCSZdNxj6xi6oG74=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    colorlog
-    requests
-  ];
-
-  nativeCheckInputs = [
-    pytest-sugar
-    pytest-timeout
-    pytestCheckHook
-    requests-mock
-  ];
-
-  pythonImportsCheck = [ "skybellpy" ];
-
-  meta = {
-    description = "Python wrapper for the Skybell alarm API";
-    homepage = "https://github.com/MisterWil/skybellpy";
-    changelog = "https://github.com/MisterWil/skybellpy/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "skybellpy";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e24d7fe82d54..166722f1bd1f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -870,6 +870,7 @@ mapAliases {
   sip_4 = throw "'sip_4' has been renamed to/replaced by 'sip4'"; # Converted to throw 2025-10-29
   sipsimple = lib.warnOnInstantiate "'sipsimple' has been renamed to 'python3-sipsimple' to fit upstream naming" python3-sipsimple; # added 2026-01-05
   skodaconnect = throw "'skodaconnect' has been removed because the package is deprecated and the upstream is unmaintained"; # added 2026-11-01
+  skybellpy = throw "'skybellpy' was removed because Home Assistant now uses 'aioskybell'"; # added 2026-12-24
   slackclient = throw "'slackclient' has been renamed to/replaced by 'slack-sdk'"; # Converted to throw 2025-10-29
   sleekxmpp = throw "'sleekxmpp' has been removed because it was deprecated in favor of 'slixmpp'"; # added 2026-01-19
   slicedimage = throw "'slicedimage' has been removed because it was unused"; # Added 2026-08-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77a8dc7c97af..a8d7b10a1c8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19536,8 +19536,6 @@ self: super: with self; {
 
   skrl = callPackage ../development/python-modules/skrl { };
 
-  skybellpy = callPackage ../development/python-modules/skybellpy { };
-
   skyboxremote = callPackage ../development/python-modules/skyboxremote { };
 
   skyfield = callPackage ../development/python-modules/skyfield { };
