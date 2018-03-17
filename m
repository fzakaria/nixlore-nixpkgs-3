From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/44] cleanup mingw
Date: Sat, 17 Mar 2018 15:42:16 +0000
Message-ID: <37254.patch.2cce00ab4ddf@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/2cce00ab4ddff395249ae85051e93a1aec8cd003
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/mingw-w64/common.nix |  5 -----
 .../os-specific/windows/mingw-w64/default.nix | 21 +++++++++++++++----
 .../os-specific/windows/mingw-w64/headers.nix |  8 +++++--
 .../windows/mingw-w64/pthreads.nix            |  8 +++----
 4 files changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/windows/mingw-w64/common.nix b/pkgs/os-specific/windows/mingw-w64/common.nix
index 2e6e3834b046..4ba874615a09 100644
--- a/pkgs/os-specific/windows/mingw-w64/common.nix
+++ b/pkgs/os-specific/windows/mingw-w64/common.nix
@@ -8,9 +8,4 @@ rec {
     url = "http://cfhcable.dl.sourceforge.net/project/mingw-w64/mingw-w64/mingw-w64-release/mingw-w64-v${version}.tar.bz2";
     sha256 = "1d4wrjfdlq5xqpv9zg6ssw4lm8jnv6522xf7d6zbjygmkswisq1a";
   };
-
-  configureFlags = [
-    "--enable-idl"
-    "--enable-secure-api"
-  ];
 }
diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index 53050435256f..13b6d0cd8ef3 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -1,8 +1,21 @@
-{ stdenv, callPackage, windows }:
+{ stdenv, callPackage, targetPlatform }:
+with stdenv.lib;
+let inherit (callPackage ./common.nix {}) name src;
+in stdenv.mkDerivation {
+#  buildInputs = [ windows.mingw_w64_headers ];
+
+  name = name + "-msvcrt";
+  inherit src;
 
-stdenv.mkDerivation {
-  inherit (callPackage ./common.nix {}) name src;
-  buildInputs = [ windows.mingw_w64_headers ];
   dontStrip = true;
   hardeningDisable = [ "stackprotector" "fortify" ];
+
+  # https://sourceforge.net/p/mingw-w64/wiki2/Cross%20Win32%20and%20Win64%20compiler/
+  # specifies that the headers should be in
+  prefix = "\${out}/${targetPlatform.config}";
+
+  configureFlags = [
+    "--enable-idl"
+    "--enable-secure-api"
+  ];
 }
diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index 03dbf712e2e5..47b72007bb12 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -1,12 +1,16 @@
-{ stdenvNoCC, callPackage }:
+{ stdenvNoCC, callPackage, hostPlatform, targetPlatform }:
 
 let
   inherit (callPackage ./common.nix {}) name src;
 
 in stdenvNoCC.mkDerivation {
-  name = name + "-headers";
+  name = name + "-headers" + stdenvNoCC.lib.optionalString (targetPlatform != hostPlatform) "-${targetPlatform.config}";
   inherit src;
 
+  # https://sourceforge.net/p/mingw-w64/wiki2/Cross%20Win32%20and%20Win64%20compiler/
+  # specifies that the headers should be in
+  prefix = "\${out}/${targetPlatform.config}";
+
   preConfigure = ''
     cd mingw-w64-headers
   '';
diff --git a/pkgs/os-specific/windows/mingw-w64/pthreads.nix b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
index 1a33e8db07e8..60baaf1e6c1f 100644
--- a/pkgs/os-specific/windows/mingw-w64/pthreads.nix
+++ b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
@@ -1,8 +1,6 @@
 { stdenv, callPackage }:
-
-let
-  inherit (callPackage ./common.nix {}) name src;
-
+with stdenv.lib;
+let inherit (callPackage ./common.nix {}) name src;
 in stdenv.mkDerivation {
   name = name + "-pthreads";
   inherit src;
@@ -10,4 +8,6 @@ in stdenv.mkDerivation {
   preConfigure = ''
     cd mingw-w64-libraries/winpthreads
   '';
+
+  hardeningDisable = [ "stackprotector" ];
 }
