From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.i2csense: drop
Date: Fri, 25 Dec 2026 01:11:10 +0000
Message-ID: <607097.patch.da98d5b89a72@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/da98d5b89a72ff6cfe33600bd059aca21016ba1f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/i2csense/default.nix       | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/i2csense/default.nix

diff --git a/pkgs/development/python-modules/i2csense/default.nix b/pkgs/development/python-modules/i2csense/default.nix
deleted file mode 100644
index 87e40b06a648..000000000000
--- a/pkgs/development/python-modules/i2csense/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  smbus-cffi,
-}:
-
-buildPythonPackage rec {
-  pname = "i2csense";
-  version = "0.0.4";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-b5wKN9lx5bimDFSYK9WAz/hL+U/twIwJfmA6jlYJwz8=";
-  };
-
-  propagatedBuildInputs = [ smbus-cffi ];
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "i2csense.bme280"
-    "i2csense.bh1750"
-    "i2csense.htu21d"
-  ];
-
-  meta = {
-    description = "Library to handle i2c sensors with the Raspberry Pi";
-    mainProgram = "i2csense";
-    homepage = "https://github.com/azogue/i2csense";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d9c64b7059c1..e2f44f08c4ed 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -397,6 +397,7 @@ mapAliases {
   HTSeq = throw "'HTSeq' has been renamed to/replaced by 'htseq'"; # Converted to throw 2025-10-29
   hydrawiser = throw "'hydrawiser' was removed because Home Assistant now uses 'pydrawise'"; # added 2026-12-24
   hypothesis_6_136 = throw "'hypothesis_6_136' has been removed as it's not needed anymore"; # Added 2026-08-26
+  i2csense = throw "'i2csense' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   i-pi = ipi; # added 2026-11-25
   ibmiotf = throw "'ibmiotf' has been removed as it was unmaintained upstream and the corresponding home-assistant integration was removed"; # Added 2026-05-04
   idna-ssl = throw "'idna-ssl' has been removed as it was archived upstream"; # Added 2026-04-23
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 257be6836f04..40552a8698ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8315,8 +8315,6 @@ self: super: with self; {
 
   i2c-tools = callPackage ../development/python-modules/i2c-tools { inherit (pkgs) i2c-tools; };
 
-  i2csense = callPackage ../development/python-modules/i2csense { };
-
   i3-py = callPackage ../development/python-modules/i3-py { };
 
   i3ipc = callPackage ../development/python-modules/i3ipc { };
