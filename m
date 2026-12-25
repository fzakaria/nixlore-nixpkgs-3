From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.python-nest: drop
Date: Fri, 25 Dec 2026 01:11:41 +0000
Message-ID: <607097.patch.2f42778627ab@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/2f42778627aba800cf4317068268e2c28032f072
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-nest/default.nix    | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-nest/default.nix

diff --git a/pkgs/development/python-modules/python-nest/default.nix b/pkgs/development/python-modules/python-nest/default.nix
deleted file mode 100644
index 3869cbd3c493..000000000000
--- a/pkgs/development/python-modules/python-nest/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  python-dateutil,
-  requests,
-  six,
-  sseclient-py,
-}:
-
-buildPythonPackage rec {
-  pname = "python-nest";
-  version = "4.2.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-01hoZbDssbJ10NA72gOtlzjZMGjsUBUoVDVM35uAOLU=";
-  };
-
-  propagatedBuildInputs = [
-    python-dateutil
-    requests
-    six
-    sseclient-py
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "nest" ];
-
-  meta = {
-    description = "Python API and command line tool for talking to the Nest™ Thermostat";
-    homepage = "https://github.com/jkoelker/python-nest";
-    license = lib.licenses.cc-by-nc-sa-40;
-    maintainers = with lib.maintainers; [ jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7793a3e24502..5c7a134cbb3a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -765,6 +765,7 @@ mapAliases {
   python-Levenshtein = throw "'python-Levenshtein' has been renamed to/replaced by 'levenshtein'"; # Converted to throw 2025-10-29
   python-lz4 = throw "'python-lz4' has been renamed to/replaced by 'lz4'"; # Converted to throw 2025-10-29
   python-mbedtls = throw "'python-mbedtls' has been removed as it is unmaintained";
+  python-nest = throw "'python-nest' was removed because Home Assistant now uses 'google-nest-sdm'"; # added 2026-12-24
   python-openzwave = throw "python-openzwave was removed because openzwave is no longer maintained upstream. Consider using python3Packages.zwave-js-server-python"; # Added 2026-05-14
   python-otcextensions = otcextensions; # Added 2026-07-31
   python-owasp-zap-v2-4 = zaproxy; # Added 2026-08-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index edee5e145aa2..2015281b0196 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17429,8 +17429,6 @@ self: super: with self; {
 
   python-ndn = callPackage ../development/python-modules/python-ndn { };
 
-  python-nest = callPackage ../development/python-modules/python-nest { };
-
   python-neutronclient = callPackage ../development/python-modules/python-neutronclient { };
 
   python-nmap = callPackage ../development/python-modules/python-nmap { };
