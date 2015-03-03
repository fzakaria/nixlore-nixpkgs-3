From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] build pythons
Date: Tue, 03 Mar 2015 22:09:07 +0000
Message-ID: <6653.patch.25e1c6afc3be@nixpkgs.nixlore.dev>
In-Reply-To: <6653@nixpkgs.nixlore.dev>
References: <6653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6653/commits/25e1c6afc3be61c0efcc635a081fbddc9644bbae
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/3.2/default.nix | 5 ++++-
 pkgs/development/interpreters/python/3.3/default.nix | 7 +++++--
 pkgs/development/interpreters/python/3.4/default.nix | 9 ++++++---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix     | 4 ++--
 4 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/3.2/default.nix b/pkgs/development/interpreters/python/3.2/default.nix
index 2645b5033440..0874ca01ec18 100644
--- a/pkgs/development/interpreters/python/3.2/default.nix
+++ b/pkgs/development/interpreters/python/3.2/default.nix
@@ -9,6 +9,7 @@
 , sqlite
 , tcl, tk
 , zlib
+, darwin
 , callPackage
 , self
 }:
@@ -23,7 +24,9 @@ let
 
   buildInputs = filter (p: p != null) [
     zlib bzip2 gdbm sqlite db readline ncurses openssl tcl tk libX11 xproto
-  ];
+  ] ++ stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    SystemConfiguration Tcl Tk
+  ]);
 in
 stdenv.mkDerivation {
   name = "python3-${version}";
diff --git a/pkgs/development/interpreters/python/3.3/default.nix b/pkgs/development/interpreters/python/3.3/default.nix
index a8953f38245a..7d96569b35ec 100644
--- a/pkgs/development/interpreters/python/3.3/default.nix
+++ b/pkgs/development/interpreters/python/3.3/default.nix
@@ -10,6 +10,7 @@
 , sqlite
 , tcl, tk
 , zlib
+, darwin
 , callPackage
 , self
 }:
@@ -25,7 +26,9 @@ let
 
   buildInputs = filter (p: p != null) [
     zlib bzip2 lzma gdbm sqlite db readline ncurses openssl tcl tk libX11 xproto
-  ];
+  ] ++ stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    SystemConfiguration Tcl Tk
+  ]);
 in
 stdenv.mkDerivation {
   name = "python3-${version}";
@@ -101,7 +104,7 @@ stdenv.mkDerivation {
       high level dynamic data types.
     '';
     license = stdenv.lib.licenses.psfl;
-    platforms = with stdenv.lib.platforms; linux ++ darwin;
+    platforms = with stdenv.lib; platforms.linux ++ platforms.darwin;
     maintainers = with stdenv.lib.maintainers; [ simons chaoflow cstrahan ];
   };
 }
diff --git a/pkgs/development/interpreters/python/3.4/default.nix b/pkgs/development/interpreters/python/3.4/default.nix
index 10bb8b3215df..74fa08135caa 100644
--- a/pkgs/development/interpreters/python/3.4/default.nix
+++ b/pkgs/development/interpreters/python/3.4/default.nix
@@ -10,6 +10,7 @@
 , sqlite
 , tcl, tk
 , zlib
+, darwin
 , callPackage
 , self
 }:
@@ -26,12 +27,14 @@ let
 
   buildInputs = filter (p: p != null) [
     zlib bzip2 lzma gdbm sqlite db readline ncurses openssl tcl tk libX11 xproto
-  ];
+  ] ++ stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    SystemConfiguration Tcl Tk
+  ]);
 in
 stdenv.mkDerivation {
   name = "python3-${fullVersion}";
   pythonVersion = majorVersion;
-  inherit majorVersion version;
+  inherit majorVersion version buildInputs;
 
   src = fetchurl {
     url = "http://www.python.org/ftp/python/${version}/Python-${fullVersion}.tar.xz";
@@ -106,7 +109,7 @@ stdenv.mkDerivation {
       high level dynamic data types.
     '';
     license = stdenv.lib.licenses.psfl;
-    platforms = with stdenv.lib.platforms; linux ++ darwin;
+    platforms = with stdenv.lib; platforms.linux ++ platforms.darwin;
     maintainers = with stdenv.lib.maintainers; [ simons chaoflow iElectric cstrahan ];
   };
 }
diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 839996c6f2ea..abcd53dcfdb5 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -101,7 +101,7 @@ with frameworks; with libs; {
   SystemConfiguration     = [ CoreFoundation Security ];
   TWAIN                   = [ Carbon ];
   Tcl                     = [];
-  Tk                      = [ ApplicationServices Carbon X11 ];
+  Tk                      = [ ApplicationServices ];
   VideoDecodeAcceleration = [ CoreFoundation CoreVideo ];
   VideoToolbox            = [ CoreFoundation CoreMedia CoreVideo ];
   WebKit                  = [ ApplicationServices Carbon JavaScriptCore OpenGL X11 ];
@@ -116,4 +116,4 @@ with frameworks; with libs; {
   OpenDirectory       = [ CoreFoundation Foundation ];
   Quartz              = [ QuickLook ];
   QuartzCore          = [ ApplicationServices CoreFoundation CoreVideo ];
-}
\ No newline at end of file
+}
