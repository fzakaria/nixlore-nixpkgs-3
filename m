From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix building Python 2.7 modules
Date: Mon, 18 May 2015 06:40:19 +0000
Message-ID: <7883.patch.be992c56b259@nixpkgs.nixlore.dev>
In-Reply-To: <7883@nixpkgs.nixlore.dev>
References: <7883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7883/commits/be992c56b259562a19334c83d5b653f41e30f5b8
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/7882
---
 pkgs/development/interpreters/python/2.7/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index b8b25c576c59..d09480b103aa 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -41,6 +41,8 @@ let
       ./deterministic-build.patch
     ];
 
+  configureFlags = "--enable-shared --with-threads --enable-unicode=ucs4";
+
   preConfigure = ''
       # Purity.
       for i in /usr /sw /opt /pkg; do
@@ -74,13 +76,12 @@ let
     pythonVersion = majorVersion;
 
     inherit majorVersion version src patches buildInputs preConfigure;
+    inherit configureFlags;
 
     LDFLAGS = stdenv.lib.optionalString (!stdenv.isDarwin) "-lgcc_s";
     C_INCLUDE_PATH = concatStringsSep ":" (map (p: "${p}/include") buildInputs);
     LIBRARY_PATH = concatStringsSep ":" (map (p: "${p}/lib") buildInputs);
 
-    configureFlags = "--enable-shared --with-threads --enable-unicode=ucs4";
-
     NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin "-msse2";
     DETERMINISTIC_BUILD = 1;
 
@@ -150,6 +151,7 @@ let
       name = "python-${moduleName}-${python.version}";
 
       inherit src patches preConfigure;
+      inherit configureFlags;
 
       buildInputs = [ python ] ++ deps;
 
