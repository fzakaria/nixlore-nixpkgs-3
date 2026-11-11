From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libunibreak: 7.0 -> 8.0
Date: Wed, 11 Nov 2026 14:39:08 +0000
Message-ID: <586752.patch.d982d2a462b2@nixpkgs.nixlore.dev>
In-Reply-To: <586752@nixpkgs.nixlore.dev>
References: <586752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586752/commits/d982d2a462b2135b6cb27eab894c8858b1048be7
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.github.com/adah1972/libunibreak/blob/libunibreak_8_0/NEWS

Assisted-by: DeepSeek V4 Pro
---
 pkgs/by-name/li/libunibreak/package.nix | 8 ++++++--
 pkgs/top-level/all-packages.nix         | 7 +++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libunibreak/package.nix b/pkgs/by-name/li/libunibreak/package.nix
index 5ad9b09d6aaf..9738fa9fc91b 100644
--- a/pkgs/by-name/li/libunibreak/package.nix
+++ b/pkgs/by-name/li/libunibreak/package.nix
@@ -3,11 +3,15 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  version ? "8.0",
+  hash ? "sha256-ssIBl+lLOJsSXSS8lDqUqIcGRPRal0PXtRRK2dqivZQ=",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libunibreak";
-  version = "7.0";
+  inherit version;
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src =
     let
@@ -17,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "adah1972";
       repo = "libunibreak";
       tag = "libunibreak_${rev_version}";
-      hash = "sha256-J+/L5pFudppf0l0Gk/6/Rwz5I59p9Aw11cUEPRPGP/8=";
+      inherit hash;
     };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef01b5678298..8f33216c135b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1420,6 +1420,13 @@ with pkgs;
 
   dune_3 = callPackage ../by-name/du/dune/package.nix { };
 
+  # libunibreak 8.0 removed the incremental line-breaking API and
+  # lb_get_char_class, which naev, coolreader and crengine-ng still use.
+  libunibreak_7 = callPackage ../by-name/li/libunibreak/package.nix {
+    version = "7.0";
+    hash = "sha256-J+/L5pFudppf0l0Gk/6/Rwz5I59p9Aw11cUEPRPGP/8=";
+  };
+
   dvc = with python3.pkgs; toPythonApplication dvc;
 
   dvc-with-remotes = dvc.override {
