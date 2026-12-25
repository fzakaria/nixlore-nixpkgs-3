From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.ueagle: drop
Date: Fri, 25 Dec 2026 01:12:05 +0000
Message-ID: <607097.patch.3416f77c4478@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/3416f77c44780f50ee959da3ef465bb0ace23e48
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ueagle/default.nix         | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ueagle/default.nix

diff --git a/pkgs/development/python-modules/ueagle/default.nix b/pkgs/development/python-modules/ueagle/default.nix
deleted file mode 100644
index 317a7d737499..000000000000
--- a/pkgs/development/python-modules/ueagle/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  requests,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "ueagle";
-  version = "0.0.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jcalbert";
-    repo = "uEagle";
-    tag = finalAttrs.version;
-    hash = "sha256-h4/cUxgBlTLEUDVPEVkPmMdldW8nJB8Gg3VTRVWZvMM=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "uEagle" ];
-
-  meta = {
-    description = "Python library Rainforest EAGLE devices";
-    homepage = "https://github.com/jcalbert/uEagle";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d3481c876789..cdb325b85d41 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -973,6 +973,7 @@ mapAliases {
   typesystem = throw "'typesystem' has been removed as it was broken, unmaintained, and archived upstream"; # Added 2025-11-27
   typical = throw "'typical' has been removed as it was broken and archived upstream"; # Added 2025-11-27
   uamqp = throw "'uamqp' has been removed because it is broken and unmaintained."; # added 2025-06-11
+  ueagle = throw "'ueagle' was removed because Home Assistant now uses 'aioeagle' and 'eagle100'"; # added 2026-12-24
   uefi-firmware-parser = uefi-firmware; # Added 2026-08-19
   ufoLib2 = throw "'ufoLib2' has been renamed to/replaced by 'ufolib2'"; # Converted to throw 2025-10-29
   unicode-slugify = throw "'unicode-slugify' has been removed becaues it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19bed5567fa8..b41ba1f2e6f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22259,8 +22259,6 @@ self: super: with self; {
 
   udtools = callPackage ../development/python-modules/udtools { };
 
-  ueagle = callPackage ../development/python-modules/ueagle { };
-
   ueberzug = callPackage ../development/python-modules/ueberzug {
     inherit (pkgs) libx11 libxext;
   };
