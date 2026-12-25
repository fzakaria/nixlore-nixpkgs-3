From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.bravia-tv: drop
Date: Fri, 25 Dec 2026 01:10:49 +0000
Message-ID: <607097.patch.40d9f0296629@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/40d9f029662958c88557845f1b6de87b5790effd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bravia-tv/default.nix      | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bravia-tv/default.nix

diff --git a/pkgs/development/python-modules/bravia-tv/default.nix b/pkgs/development/python-modules/bravia-tv/default.nix
deleted file mode 100644
index 3a9677b40d98..000000000000
--- a/pkgs/development/python-modules/bravia-tv/default.nix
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
-  pname = "bravia-tv";
-  version = "1.0.11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "dcnielsen90";
-    repo = "python-bravia-tv";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-g47bDd5bZl0jad3o6T1jJLcnZj8nx944kz3Vxv8gD2U=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  # Package does not include tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "bravia_tv" ];
-
-  meta = {
-    homepage = "https://github.com/dcnielsen90/python-bravia-tv";
-    description = "Python library for Sony Bravia TV remote control";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b3d0bcfe0e17..aeb3b5140ee5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -169,6 +169,7 @@ mapAliases {
   bme680 = throw "'bme680' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   boiboite-opener-framework = throw "'boiboite-opener-framework' has been removed as it was unmaintained upstream"; # Added 2026-03-23
   bond-api = throw "'bond-api' was removed because Home Assistant now uses 'bond-async'"; # added 2026-12-24
+  bravia-tv = throw "'bravia-tv' was removed because Home Assistant now uses 'pybravia'"; # added 2026-12-24
   brother-ql = brother-ql-next; # Added 2026-08-08
   bsblan = throw "'bsblan' has been renamed to/replaced by 'python-bsblan'"; # Converted to throw 2025-10-29
   bsddb3 = throw "'bsddb3' has been removed because it was deprecated in favor of 'berkeleydb'"; # added 2026-01-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0767c2c6c12..b1fd5ac2e875 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2706,8 +2706,6 @@ self: super: with self; {
 
   bravado-core = callPackage ../development/python-modules/bravado-core { };
 
-  bravia-tv = callPackage ../development/python-modules/bravia-tv { };
-
   brax = callPackage ../development/python-modules/brax { };
 
   breathe = callPackage ../development/python-modules/breathe { };
