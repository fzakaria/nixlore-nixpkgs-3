From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.homeconnect: drop
Date: Fri, 25 Dec 2026 01:11:08 +0000
Message-ID: <607097.patch.60ce02417a21@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/60ce02417a214ecd4908b836e16c41ef3235ce75
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/homeconnect/default.nix    | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/homeconnect/default.nix

diff --git a/pkgs/development/python-modules/homeconnect/default.nix b/pkgs/development/python-modules/homeconnect/default.nix
deleted file mode 100644
index 02dd2611e070..000000000000
--- a/pkgs/development/python-modules/homeconnect/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  requests,
-  requests-oauthlib,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "homeconnect";
-  version = "0.8.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-W475a+TlGiKRR1EDYiFVmApmQfmft85iBQLRnbEmcuA=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    requests
-    requests-oauthlib
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "homeconnect" ];
-
-  meta = {
-    description = "Python client for the BSH Home Connect REST API";
-    homepage = "https://github.com/DavidMStraub/homeconnect";
-    changelog = "https://github.com/DavidMStraub/homeconnect/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d6a5521c7c02..7c380cc9a8d4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -391,6 +391,7 @@ mapAliases {
   hologram = throw "'hologram' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   homeassistant-bring-api = throw "'homeassistant-bring-api' has been renamed to/replaced by 'bring-api'"; # Converted to throw 2025-10-29
   homeassistant-stubs = throw "'homeassistant-stubs' has been archived upstream. Use the full 'home-assistant' package instead for typing information."; # added 2026-10-07"
+  homeconnect = throw "'homeconnect' was removed because Home Assistant now uses 'aiohomeconnect'"; # added 2026-12-24
   homepluscontrol = throw "'homepluscontrol' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   howdoi = throw "'howdoi' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   HTSeq = throw "'HTSeq' has been renamed to/replaced by 'htseq'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 479d5fb61e9f..f0faf860085f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7889,8 +7889,6 @@ self: super: with self; {
 
   home-connect-async = callPackage ../development/python-modules/home-connect-async { };
 
-  homeconnect = callPackage ../development/python-modules/homeconnect { };
-
   homekit-audio-proxy = callPackage ../development/python-modules/homekit-audio-proxy { };
 
   homelink-integration-api = callPackage ../development/python-modules/homelink-integration-api { };
