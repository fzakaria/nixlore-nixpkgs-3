From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.python-twitch-client: drop
Date: Fri, 25 Dec 2026 01:11:42 +0000
Message-ID: <607097.patch.9f69a65266a9@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/9f69a65266a9a7c88502f00562e7b6afbbf230b3
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-twitch-client/default.nix          | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-twitch-client/default.nix

diff --git a/pkgs/development/python-modules/python-twitch-client/default.nix b/pkgs/development/python-modules/python-twitch-client/default.nix
deleted file mode 100644
index bbbfed69a8d0..000000000000
--- a/pkgs/development/python-modules/python-twitch-client/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  requests,
-  responses,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "python-twitch-client";
-  version = "0.7.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tsifrer";
-    repo = "python-twitch-client";
-    tag = version;
-    hash = "sha256-gxBpltwExb9bg3HLkz/MNlP5Q3/x97RHxhbwNqqanIM=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ requests ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    responses
-  ];
-
-  pythonImportsCheck = [ "twitch" ];
-
-  disabledTests = [
-    # Tests require network access
-    "test_delete_from_community"
-    "test_update"
-  ];
-
-  meta = {
-    description = "Python wrapper for the Twitch API";
-    homepage = "https://github.com/tsifrer/python-twitch-client";
-    changelog = "https://github.com/tsifrer/python-twitch-client/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5c7a134cbb3a..b80fc5e7151c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -772,6 +772,7 @@ mapAliases {
   python-qt = throw "python-qt has been removed, because hard to maintain and not required by anything"; # Added 2025-01-14
   python-simple-hipchat = throw "'python-simple-hipchat' has been removed because it was broken and unmaintained"; # added 2025-08-26
   python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'"; # Converted to throw 2025-10-29
+  python-twitch-client = throw "'python-twitch-client' was removed because Home Assistant now uses 'twitchapi'"; # added 2026-12-24
   python-twitter = throw "'python-twitter' has been removed because it is archived upstream"; # Added 2026-11-01
   python-u2flib-server = throw "'python-u2flib-server' has been removed, since it was broken and archived upstream"; # added 2025-11-08
   python-unrar = unrar; # Added 2026-08-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2015281b0196..1bfa88ede086 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17599,8 +17599,6 @@ self: super: with self; {
 
   python-tsp = callPackage ../development/python-modules/python-tsp { };
 
-  python-twitch-client = callPackage ../development/python-modules/python-twitch-client { };
-
   python-u2flib-host = callPackage ../development/python-modules/python-u2flib-host { };
 
   python-uinput = callPackage ../development/python-modules/python-uinput { };
