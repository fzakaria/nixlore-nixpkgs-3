From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysingleton: drop
Date: Sat, 18 Jul 2026 22:08:24 +0000
Message-ID: <543344.patch.7241e8d388c4@nixpkgs.nixlore.dev>
In-Reply-To: <543344@nixpkgs.nixlore.dev>
References: <543344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543344/commits/7241e8d388c4889a36d9d9887fd1fbfa16b6ac07
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260718220824._5S7O7IZNSlMK7cwfXA9VYYg1GJVAFbbndH4wVQQwqk@z>

---
 .../python-modules/pysingleton/default.nix    | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pysingleton/default.nix

diff --git a/pkgs/development/python-modules/pysingleton/default.nix b/pkgs/development/python-modules/pysingleton/default.nix
deleted file mode 100644
index 89dcc13af04d..000000000000
--- a/pkgs/development/python-modules/pysingleton/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "pysingleton";
-  version = "0.2.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-V3bnpLoLqyZwnaYE9OZIxYFDhf7zQBByPbPaDUGw28w=";
-  };
-
-  pythonImportsCheck = [ "singleton" ];
-
-  # No tests in the Pypi package.
-  doCheck = false;
-
-  meta = {
-    description = "Provides a decorator to create thread-safe singleton classes";
-    homepage = "https://github.com/timofurrer/pysingleton";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kalbasit ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cbea43fce52a..2a44de111ae2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -656,6 +656,7 @@ mapAliases {
   pyside6-fluent-widgets = throw "pyside6-fluent-widgets has been removed, since it is unmaintained"; # added 2025-08-20
   pysidesix-frameless-window = throw "pysidesix-frameless-window has been removed, since it is unmaintained"; # added 2025-08-20
   pysigma-pipeline-crowdstrike = pysigma-backend-crowdstrike; # added 2026-08-17
+  pysingleton = throw "'pysingleton' has been removed has it was abandonned"; # Added 2026-07-19
   pysmart-smartx = throw "'pysmart-smartx' has been renamed to/replaced by 'pysmart'"; # Converted to throw 2025-10-29
   pysmartapp = throw "'pysmartapp' has been removed since it is deprecated and archived upstream."; # Added 2026-06-03
   pySmartDL = throw "'pySmartDL' has been renamed to/replaced by 'pysmartdl'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cf933c96562..b2507c792ae8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16688,8 +16688,6 @@ self: super: with self; {
 
   pysindy = callPackage ../development/python-modules/pysindy { };
 
-  pysingleton = callPackage ../development/python-modules/pysingleton { };
-
   pyskyqhub = callPackage ../development/python-modules/pyskyqhub { };
 
   pyskyqremote = callPackage ../development/python-modules/pyskyqremote { };
