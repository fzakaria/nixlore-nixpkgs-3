From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/80] Matthew's suggestions
Date: Thu, 23 May 2019 20:54:37 +0000
Message-ID: <61972.patch.60a6820d01d3@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/60a6820d01d31de971c0a74cef7ae75bf2dd86da
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ebtables/default.nix | 35 ++++++++++-----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/pkgs/os-specific/linux/ebtables/default.nix b/pkgs/os-specific/linux/ebtables/default.nix
index ff211b2dea88..520ef218c3b7 100644
--- a/pkgs/os-specific/linux/ebtables/default.nix
+++ b/pkgs/os-specific/linux/ebtables/default.nix
@@ -1,17 +1,6 @@
-{ lib, stdenv, fetchurl, enableDebug ? false, enableStatic ? false }:
+{ lib, stdenv, fetchurl, enableStatic ? false }:
 
-let staticBuildOpts = {
-      buildFlags = [ "static" ];
-
-      installPhase = ''
-        mkdir -p $out/bin
-        cp static $out/bin/ebtables
-
-        mkdir -p $out/etc
-        cp ethertypes $out/etc/ethertypes
-      '';
-    };
-in stdenv.mkDerivation (rec {
+stdenv.mkDerivation (rec {
   name = "ebtables-${version}";
   version = "2.0.10-4";
 
@@ -23,7 +12,7 @@ in stdenv.mkDerivation (rec {
   makeFlags =
     [ "LIBDIR=$(out)/lib" "BINDIR=$(out)/sbin" "MANDIR=$(out)/share/man"
       "ETCDIR=$(out)/etc" "INITDIR=$(TMPDIR)" "SYSCONFIGDIR=$(out)/etc/sysconfig"
-      "LOCALSTATEDIR=/var" "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+      "LOCALSTATEDIR=/var" "CC=${stdenv.cc.targetPrefix}cc"
     ];
 
   patches = lib.optional stdenv.hostPlatform.isMusl ./musl-compatibility.patch ++
@@ -34,15 +23,23 @@ in stdenv.mkDerivation (rec {
       substituteInPlace Makefile --replace '-o root -g root' ""
     '';
 
-  NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
+  buildFlags = if enableStatic then [ "static" ] else null ;
+
+  installPhase = if enableStatic then ''
+    mkdir -p $out/bin
+    cp static $out/bin/ebtables
+
+    mkdir -p $out/etc
+    cp ethertypes $out/etc/ethertypes
+  '' else null;
+
+  NIX_CFLAGS_COMPILE =
     ["-Wno-error"] ++
     lib.optionals stdenv.hostPlatform.isMusl [
       "-D__THROW="
       "-Du_int8_t=uint8_t"
       "-Du_int32_t=uint32_t"
-    ] ++
-    lib.optional enableDebug "-g3"
-  );
+    ];
 
   dontStrip = enableDebug;
   preInstall = "mkdir -p $out/etc/sysconfig";
@@ -53,4 +50,4 @@ in stdenv.mkDerivation (rec {
     license = licenses.gpl2;
     platforms = platforms.linux;
   };
-} // (if enableStatic then staticBuildOpts else {}))
+};
