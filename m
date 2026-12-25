From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.samsungctl: drop
Date: Fri, 25 Dec 2026 01:11:52 +0000
Message-ID: <607097.patch.38280230a405@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/38280230a40532d5a0bd5ed02c85bcf587cbdfec
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/samsungctl/default.nix     | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/samsungctl/default.nix

diff --git a/pkgs/development/python-modules/samsungctl/default.nix b/pkgs/development/python-modules/samsungctl/default.nix
deleted file mode 100644
index 801375b5f339..000000000000
--- a/pkgs/development/python-modules/samsungctl/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-
-  # extra: websocket
-  websocket-client,
-}:
-
-buildPythonPackage rec {
-  pname = "samsungctl";
-  version = "0.7.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-L8F1+3MLOeuu1dldsXim2u7BuAIUawEW7RPnYpob/0Y=";
-  };
-
-  optional-dependencies = {
-    websocket = [ websocket-client ];
-    # interactive_ui requires curses package
-  };
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "samsungctl" ];
-
-  meta = {
-    description = "Remote control Samsung televisions via a TCP/IP connection";
-    mainProgram = "samsungctl";
-    homepage = "https://github.com/Ape/samsungctl";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c0ec0b508152..5eb4c6158dae 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -848,6 +848,7 @@ mapAliases {
   ruffus = throw "'ruffus' has been removed as it was unmaintained and abandoned upstream"; # Added 2026-03-21
   russound = throw "'russound' was removed because Home Assistant now uses 'aiorussound'"; # added 2026-12-24
   sabyenc3 = throw "'sabyenc3' was removed because its only consumer, SABnzbd, now uses 'sabctools'"; # added 2026-12-21
+  samsungctl = throw "'samsungctl' was removed because Home Assistant now uses 'samsungtvws'"; # added 2026-12-24
   sane = python-sane; # added 2026-12-16
   sapi-python-client = throw "'sapi-python-client' has been renamed to/replaced by 'kbcstorage'"; # Converted to throw 2025-10-29
   schemainspect = throw "schemainspect has been removed because it has transitively been marked broken since May 2024, and is unmaintained upstream."; # Added 2025-10-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c39a9f6a10f9..f1ae8fe6860d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18912,8 +18912,6 @@ self: super: with self; {
 
   samsung-exlink = callPackage ../development/python-modules/samsung-exlink { };
 
-  samsungctl = callPackage ../development/python-modules/samsungctl { };
-
   samsungtvws = callPackage ../development/python-modules/samsungtvws { };
 
   saneyaml = callPackage ../development/python-modules/saneyaml { };
