From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroc-ice: fix on Darwin
Date: Sat, 07 Sep 2019 00:08:09 +0000
Message-ID: <68235.patch.8c2f94ac1963@nixpkgs.nixlore.dev>
In-Reply-To: <68235@nixpkgs.nixlore.dev>
References: <68235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68235/commits/8c2f94ac19638d0cd600c2f5a619453245ad1dc0
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zeroc-ice/default.nix      | 2 +-
 pkgs/development/python-modules/zeroc-ice/default.nix | 9 +++++++--
 pkgs/top-level/python-packages.nix                    | 4 +++-
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/zeroc-ice/default.nix b/pkgs/development/libraries/zeroc-ice/default.nix
index 9a69d3168c5d..9f2f86a8d531 100644
--- a/pkgs/development/libraries/zeroc-ice/default.nix
+++ b/pkgs/development/libraries/zeroc-ice/default.nix
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isDarwin [ darwin.cctools libiconv Security ];
 
   prePatch = lib.optional stdenv.isDarwin ''
-    substituteInPlace Make.rules.Darwin \
+    substituteInPlace config/Make.rules \
         --replace xcrun ""
   '';
 
diff --git a/pkgs/development/python-modules/zeroc-ice/default.nix b/pkgs/development/python-modules/zeroc-ice/default.nix
index 978f8749d3b3..598c3986a917 100644
--- a/pkgs/development/python-modules/zeroc-ice/default.nix
+++ b/pkgs/development/python-modules/zeroc-ice/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, openssl, bzip2 }:
+{ stdenv, lib, buildPythonPackage, fetchPypi, openssl, bzip2, darwin, libiconv, Security }:
 
 buildPythonPackage rec {
   pname = "zeroc-ice";
@@ -9,7 +9,12 @@ buildPythonPackage rec {
     sha256 = "1bs7h3k9nd1gls2azgp8gz9407cslxbi2x1gspab8p87a61pjim8";
   };
 
-  buildInputs = [ openssl bzip2 ];
+  buildInputs = [ openssl bzip2 ]
+    ++ lib.optionals stdenv.isDarwin [ darwin.cctools libiconv Security ];
+
+  postPatch = lib.optional stdenv.isDarwin ''
+    sed -i '/xcrun/d' setup.py
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://zeroc.com/;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fb43b48cc67..eab13cf68302 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6192,7 +6192,9 @@ in {
     inherit python;
   })).python;
 
-  zeroc-ice = callPackage ../development/python-modules/zeroc-ice { };
+  zeroc-ice = callPackage ../development/python-modules/zeroc-ice {
+    inherit (pkgs.darwin.apple_sdk.frameworks) Security;
+  };
 
   zm-py = callPackage ../development/python-modules/zm-py { };
 
