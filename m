From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] pam: Factor out dependencies
Date: Thu, 15 Jan 2015 22:47:55 +0000
Message-ID: <5796.patch.7141d96bde21@nixpkgs.nixlore.dev>
In-Reply-To: <5796@nixpkgs.nixlore.dev>
References: <5796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5796/commits/7141d96bde218141ed73bd82cc806d075e0d07f4
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam/default.nix | 67 +++++++++++++++++---------
 1 file changed, 43 insertions(+), 24 deletions(-)

diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
index 29cfa64b22d8..96debd66e5b1 100644
--- a/pkgs/os-specific/linux/pam/default.nix
+++ b/pkgs/os-specific/linux/pam/default.nix
@@ -1,5 +1,16 @@
-{ stdenv, fetchurl, flex, cracklib }:
+{ stdenv, fetchurl, pkgconfig
 
+# Optional Depdencies
+, cracklib ? null, libaudit ? null, db ? null
+}:
+
+with stdenv;
+let
+  optCracklib = shouldUsePkg cracklib;
+  optLibaudit = shouldUsePkg libaudit;
+  optDb = shouldUsePkg db;
+in
+with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "linux-pam-${version}";
   version = "1.2.0";
@@ -9,37 +20,45 @@ stdenv.mkDerivation rec {
     sha256 = "192y2fgf24a5qsg7rl1mzgw5axs5lg8kqamkfff2x50yjv2ym2yd";
   };
 
-  nativeBuildInputs = [ flex ];
-
-  buildInputs = [ cracklib ];
-
-  crossAttrs = {
-    propagatedBuildInputs = [ flex.crossDrv cracklib.crossDrv ];
-    preConfigure = preConfigure + ''
-      ar x ${flex.crossDrv}/lib/libfl.a
-      mv libyywrap.o libyywrap-target.o
-      ar x ${flex}/lib/libfl.a
-      mv libyywrap.o libyywrap-host.o
-      export LDFLAGS="$LDFLAGS $PWD/libyywrap-target.o"
-      sed -e 's/@CC@/gcc/' -i doc/specs/Makefile.in
-    '';
-    postConfigure = ''
-      sed -e "s@ $PWD/libyywrap-target.o@ $PWD/libyywrap-host.o@" -i doc/specs/Makefile
-    '';
-  };
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ optCracklib optLibaudit optDb ];
+
+  configureFlags = [
+    (mkOther                        "sysconfdir"      "/etc")
+    (mkOther                        "localstatedir"   "/var")
+    (mkOther                        "includedir"   "\${out}/include/security")
+    (mkEnable false                 "static-modules"  null)
+    (mkEnable true                  "pie"             null)
+    (mkEnable false                 "prelude"         null)
+    (mkEnable false                 "debug"           null)
+    (mkEnable false                 "pamlocking"      null)
+    (mkEnable true                  "read-both-confs" null)
+    (mkEnable true                  "lckpwdf"         null)
+    (mkWith   true                  "xauth"           "/run/current-system/sw/bin/xauth")
+    (mkEnable (optCracklib != null) "cracklib"        null)
+    (mkEnable (optLibaudit != null) "audit"           null)
+    (mkEnable (optDb != null)       "db"              "db")
+    (mkEnable true                  "nis"             null)  # TODO: Consider tirpc support here
+    (mkEnable false                 "selinux"         null)
+    (mkEnable false                 "regenerate-docu" null)
+  ];
+
+  installFlags = [
+    "sysconfdir=\${out}/etc"
+    "SCONFIGDIR=\${out}/etc/security"
+  ];
 
   postInstall = ''
+    # Prepare unix_chkpwd for setuid wrapping
     mv -v $out/sbin/unix_chkpwd{,.orig}
     ln -sv /var/setuid-wrappers/unix_chkpwd $out/sbin/unix_chkpwd
   '';
 
-  preConfigure = ''
-    configureFlags="$configureFlags --includedir=$out/include/security"
-  '';
-
   meta = {
     homepage = http://ftp.kernel.org/pub/linux/libs/pam/;
     description = "Pluggable Authentication Modules, a flexible mechanism for authenticating user";
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ wkennington ];
   };
 }
