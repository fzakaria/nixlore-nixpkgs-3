From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl-9_0,tk-9_0: 9.0.4 -> 9.0.5
Date: Wed, 23 Dec 2026 14:43:34 +0000
Message-ID: <606450.patch.8e3125dc06e1@nixpkgs.nixlore.dev>
In-Reply-To: <606450@nixpkgs.nixlore.dev>
References: <606450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606450/commits/8e3125dc06e17623d1232f3a70479bebf207c52f
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/9.0.nix | 22 ++--------------------
 pkgs/development/libraries/tk/9.0.nix     |  2 +-
 2 files changed, 3 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/9.0.nix b/pkgs/development/interpreters/tcl/9.0.nix
index a2e6f510f402..727b4e285fb3 100644
--- a/pkgs/development/interpreters/tcl/9.0.nix
+++ b/pkgs/development/interpreters/tcl/9.0.nix
@@ -1,6 +1,5 @@
 {
   callPackage,
-  fetchpatch,
   fetchzip,
   lib,
   stdenv,
@@ -11,32 +10,15 @@ callPackage ./generic.nix (
   args
   // rec {
     release = "9.0";
-    version = "${release}.4";
+    version = "${release}.5";
 
     # Note: when updating, the hash in pkgs/development/libraries/tk/9.0.nix must also be updated!
 
     src = fetchzip {
       url = "mirror://sourceforge/tcl/tcl${version}-src.tar.gz";
-      hash = "sha256-2yfj4ddGX/QT601NKG5y30LToMBu3jomFGnNUdzRaNw=";
+      hash = "sha256-XHjz/1EoCPrzTG3HmI8a+JG5PFtC7O7sdlZrRlqer1A=";
     };
 
-    # Gives the `win` build system the `--with-tzdata` the `unix` one always
-    # had. Drop once a 9.0.x release carries it.
-    #
-    # `includes` leaves out `win/configure`: it is generated, and we run
-    # `autoreconf` over the patched `configure.ac` ourselves.
-    patches = [
-      (fetchpatch {
-        name = "windows-disable-tzdata.patch";
-        url = "https://github.com/tcltk/tcl/commit/54b509164606717adb3fbeacf71524f0a6e940f4.patch";
-        includes = [
-          "win/configure.ac"
-          "win/Makefile.in"
-        ];
-        hash = "sha256-jEyT8GI8ZXNzL9OTX1z58fX8qlcixGwNlhFqxMiMga8=";
-      })
-    ];
-
     extraPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
       substituteInPlace unix/configure unix/configure.ac \
         --replace-fail '`uname -s`' '${stdenv.hostPlatform.uname.system}'
diff --git a/pkgs/development/libraries/tk/9.0.nix b/pkgs/development/libraries/tk/9.0.nix
index c2163cd226b4..6eeaf380d6d6 100644
--- a/pkgs/development/libraries/tk/9.0.nix
+++ b/pkgs/development/libraries/tk/9.0.nix
@@ -11,7 +11,7 @@ callPackage ./generic.nix (
 
     src = fetchzip {
       url = "mirror://sourceforge/tcl/tk${tcl.version}-src.tar.gz";
-      hash = "sha256-G0V6SWe2PF/EEg2qI41c0AAVMYLcCdJtnKlkRxbs5HQ=";
+      hash = "sha256-iSuCwIj2ly+UKKCZRlCVuwa6INh9Q98LgrZ2tSc6eU8=";
     };
 
     patches = [
