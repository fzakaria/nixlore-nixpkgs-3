From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Link ebtables statically when using musl
Date: Sun, 11 Nov 2018 18:23:15 +0000
Message-ID: <50242.patch.bce97459657a@nixpkgs.nixlore.dev>
In-Reply-To: <50242@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242/commits/bce97459657a4249add7b569646783a758e1efeb
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ebtables/default.nix   | 33 ++++++++++++++++---
 .../linux/ebtables/musl-compatibility.patch   | 29 ++++++++++++++++
 .../linux/ebtables/no-as-needed.patch         | 11 +++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 69 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/os-specific/linux/ebtables/musl-compatibility.patch
 create mode 100644 pkgs/os-specific/linux/ebtables/no-as-needed.patch

diff --git a/pkgs/os-specific/linux/ebtables/default.nix b/pkgs/os-specific/linux/ebtables/default.nix
index 9d92575b6687..ff211b2dea88 100644
--- a/pkgs/os-specific/linux/ebtables/default.nix
+++ b/pkgs/os-specific/linux/ebtables/default.nix
@@ -1,6 +1,17 @@
-{ stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, enableDebug ? false, enableStatic ? false }:
 
-stdenv.mkDerivation rec {
+let staticBuildOpts = {
+      buildFlags = [ "static" ];
+
+      installPhase = ''
+        mkdir -p $out/bin
+        cp static $out/bin/ebtables
+
+        mkdir -p $out/etc
+        cp ethertypes $out/etc/ethertypes
+      '';
+    };
+in stdenv.mkDerivation (rec {
   name = "ebtables-${version}";
   version = "2.0.10-4";
 
@@ -12,16 +23,28 @@ stdenv.mkDerivation rec {
   makeFlags =
     [ "LIBDIR=$(out)/lib" "BINDIR=$(out)/sbin" "MANDIR=$(out)/share/man"
       "ETCDIR=$(out)/etc" "INITDIR=$(TMPDIR)" "SYSCONFIGDIR=$(out)/etc/sysconfig"
-      "LOCALSTATEDIR=/var"
+      "LOCALSTATEDIR=/var" "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
     ];
 
+  patches = lib.optional stdenv.hostPlatform.isMusl ./musl-compatibility.patch ++
+            lib.optional stdenv.hostPlatform.isAarch32 ./no-as-needed.patch;
+
   preBuild =
     ''
       substituteInPlace Makefile --replace '-o root -g root' ""
     '';
 
-  NIX_CFLAGS_COMPILE = "-Wno-error";
+  NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
+    ["-Wno-error"] ++
+    lib.optionals stdenv.hostPlatform.isMusl [
+      "-D__THROW="
+      "-Du_int8_t=uint8_t"
+      "-Du_int32_t=uint32_t"
+    ] ++
+    lib.optional enableDebug "-g3"
+  );
 
+  dontStrip = enableDebug;
   preInstall = "mkdir -p $out/etc/sysconfig";
 
   meta = with stdenv.lib; {
@@ -30,4 +53,4 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     platforms = platforms.linux;
   };
-}
+} // (if enableStatic then staticBuildOpts else {}))
diff --git a/pkgs/os-specific/linux/ebtables/musl-compatibility.patch b/pkgs/os-specific/linux/ebtables/musl-compatibility.patch
new file mode 100644
index 000000000000..b5c737e36e08
--- /dev/null
+++ b/pkgs/os-specific/linux/ebtables/musl-compatibility.patch
@@ -0,0 +1,29 @@
+diff -ru '-x=~' ./include/linux/netfilter_bridge/ebtables.h ../ebtables-v2.0.10-4/include/linux/netfilter_bridge/ebtables.h
+--- ./include/linux/netfilter_bridge/ebtables.h	2018-11-02 22:33:49.240988662 -0700
++++ ../ebtables-v2.0.10-4/include/linux/netfilter_bridge/ebtables.h	2018-11-02 22:43:13.916282778 -0700
+@@ -15,7 +15,9 @@
+ #define __LINUX_BRIDGE_EFF_H
+ #include <linux/if.h>
+ #include <linux/netfilter_bridge.h>
++#define ethhdr ethhdr_lx
+ #include <linux/if_ether.h>
++#undef ethhdr
+ 
+ #define EBT_TABLE_MAXNAMELEN 32
+ #define EBT_CHAIN_MAXNAMELEN EBT_TABLE_MAXNAMELEN
+Only in ../ebtables-v2.0.10-4/include/linux/netfilter_bridge: ebtables.h~
+diff -ru '-x=~' ./include/linux/netfilter_bridge.h ../ebtables-v2.0.10-4/include/linux/netfilter_bridge.h
+--- ./include/linux/netfilter_bridge.h	2018-11-02 22:33:49.241988663 -0700
++++ ../ebtables-v2.0.10-4/include/linux/netfilter_bridge.h	2018-11-02 22:43:28.363296929 -0700
+@@ -5,7 +5,9 @@
+  */
+ 
+ #include <linux/netfilter.h>
++#define ethhdr ethhdr_lx
+ #include <linux/if_ether.h>
++#undef ethhdr
+ #include <linux/if_vlan.h>
+ #include <linux/if_pppox.h>
+ 
+Only in ../ebtables-v2.0.10-4/include/linux: netfilter_bridge.h~
+Only in ../ebtables-v2.0.10-4/: useful_functions.c~
diff --git a/pkgs/os-specific/linux/ebtables/no-as-needed.patch b/pkgs/os-specific/linux/ebtables/no-as-needed.patch
new file mode 100644
index 000000000000..214a1354bf5b
--- /dev/null
+++ b/pkgs/os-specific/linux/ebtables/no-as-needed.patch
@@ -0,0 +1,11 @@
+--- ebtables-v2.0.10-4.orig/Makefile	2011-12-15 12:02:47.000000000 -0800
++++ ebtables-v2.0.10-4/Makefile	2012-12-17 22:09:45.065973753 -0800
+@@ -90,7 +90,7 @@
+ 	$(CC) -shared $(LDFLAGS) -Wl,-soname,libebtc.so -o libebtc.so -lc $(OBJECTS2)
+ 
+ ebtables: $(OBJECTS) ebtables-standalone.o libebtc.so
+-	$(CC) $(CFLAGS) $(CFLAGS_SH_LIB) $(LDFLAGS) -o $@ ebtables-standalone.o -I$(KERNEL_INCLUDES) -L. -Lextensions -lebtc $(EXT_LIBSI) \
++	$(CC) $(CFLAGS) $(CFLAGS_SH_LIB) $(LDFLAGS) -o $@ ebtables-standalone.o -I$(KERNEL_INCLUDES) -L. -Lextensions -Wl,--no-as-needed $(EXT_LIBSI) -lebtc \
+ 	-Wl,-rpath,$(LIBDIR)
+ 
+ ebtablesu: ebtablesu.c
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfddbd965d13..468e5c1cc5d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14143,7 +14143,7 @@ with pkgs;
 
   lightum = callPackage ../os-specific/linux/lightum { };
 
-  ebtables = callPackage ../os-specific/linux/ebtables { };
+  ebtables = callPackage ../os-specific/linux/ebtables { enableStatic = stdenv.hostPlatform.isMusl; };
 
   facetimehd-firmware = callPackage ../os-specific/linux/firmware/facetimehd-firmware { };
 
