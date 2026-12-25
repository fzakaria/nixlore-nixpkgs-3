From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.readlike: drop
Date: Fri, 25 Dec 2026 01:11:47 +0000
Message-ID: <607097.patch.617e6b78486e@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/617e6b78486e12bad33dd4cc7bae648f1db95d3d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/readlike/default.nix       | 32 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/readlike/default.nix

diff --git a/pkgs/development/python-modules/readlike/default.nix b/pkgs/development/python-modules/readlike/default.nix
deleted file mode 100644
index 0de5a89e99da..000000000000
--- a/pkgs/development/python-modules/readlike/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  unittestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "readlike";
-  version = "0.1.3";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "jangler";
-    repo = "readlike";
-    tag = finalAttrs.version;
-    hash = "sha256-gWFkKrp9nyhYUSS89MfQJXISnbs8akH+ahgi3RSSiNc=";
-  };
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  unittestFlags = [
-    "--start-directory=tests"
-  ];
-
-  meta = {
-    description = "GNU Readline-like line editing module";
-    homepage = "https://github.com/jangler/readlike";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 10fb648c8e5f..ee0b6f98d433 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -817,6 +817,7 @@ mapAliases {
   raincloudy = throw "'raincloudy' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   random-user-agent = throw "random-user-agent has been removed as it was abandoned upstream in 2018; use fake-useragent instead"; # Added 2025-10-17
   raylib-python-cffi = raylib; # added 2026-09-07
+  readlike = throw "'readlike' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   readme_renderer = throw "'readme_renderer' has been renamed to/replaced by 'readme-renderer'"; # Converted to throw 2025-10-29
   readthedocs-sphinx-ext = throw "'readthedocs-sphinx-ext' has been removed because it was archived upstream."; # added 2025-12-03
   recursivePthLoader = throw "'recursivePthLoader' has been renamed to/replaced by 'recursive-pth-loader'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index baaa310cd2b0..96515c81bc13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18251,8 +18251,6 @@ self: super: with self; {
 
   readerwriterlock = callPackage ../development/python-modules/readerwriterlock { };
 
-  readlike = callPackage ../development/python-modules/readlike { };
-
   readmdict = callPackage ../development/python-modules/readmdict { };
 
   readme = callPackage ../development/python-modules/readme { };
