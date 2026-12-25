From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.tuya-iot-py-sdk: drop
Date: Fri, 25 Dec 2026 01:12:03 +0000
Message-ID: <607097.patch.ac968be05730@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/ac968be05730b998dc4b7f51b093fccb7b452ac1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tuya-iot-py-sdk/default.nix               | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tuya-iot-py-sdk/default.nix

diff --git a/pkgs/development/python-modules/tuya-iot-py-sdk/default.nix b/pkgs/development/python-modules/tuya-iot-py-sdk/default.nix
deleted file mode 100644
index eb49efb6a5dd..000000000000
--- a/pkgs/development/python-modules/tuya-iot-py-sdk/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  paho-mqtt,
-  pycryptodome,
-  requests,
-  websocket-client,
-}:
-
-buildPythonPackage rec {
-  pname = "tuya-iot-py-sdk";
-  version = "0.6.6";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "tuya";
-    repo = "tuya-iot-python-sdk";
-    rev = "v${version}";
-    hash = "sha256-KmSVa71CM/kNhzE4GznaxISGmIaV+UcTSn3v+fmxmrQ=";
-  };
-
-  propagatedBuildInputs = [
-    paho-mqtt
-    pycryptodome
-    requests
-    websocket-client
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "tuya_iot" ];
-
-  meta = {
-    description = "Tuya IoT Python SDK for Tuya Open API";
-    homepage = "https://github.com/tuya/tuya-iot-python-sdk";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 427853368742..b08616807a00 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -957,6 +957,7 @@ mapAliases {
   trino-python-client = trino; # added 2026-11-25
   ts1-signatures = warnAlias "'ts1-signatures' has been renamed to 'th1'" th1; # Added 2026-11-07
   tunigo = throw "'tunigo' has been removed because the Tunigo service is no longer operational. For similar functionality, consider the Spotify Web API."; # Added 2026-11-20
+  tuya-iot-py-sdk = throw "'tuya-iot-py-sdk' was removed because Home Assistant now uses 'tuya-device-sharing-sdk'"; # added 2026-12-24
   tuyaha = throw "'tuyaha' has been removed because it is unmaintained upstream. Use 'tuya-iot-py-sdk' instead."; # Added 2026-11-22
   tvdb_api = throw "'tvdb_api' has been renamed to/replaced by 'tvdb-api'"; # Converted to throw 2025-10-29
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8646678289ea..5a7ca0bd5cc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21662,8 +21662,6 @@ self: super: with self; {
 
   tuya-device-sharing-sdk = callPackage ../development/python-modules/tuya-device-sharing-sdk { };
 
-  tuya-iot-py-sdk = callPackage ../development/python-modules/tuya-iot-py-sdk { };
-
   tvdb-api = callPackage ../development/python-modules/tvdb-api { };
 
   tweepy = callPackage ../development/python-modules/tweepy { };
