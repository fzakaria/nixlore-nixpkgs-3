From: "Craig Younkins" <cyounkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] net_snmp: 5.7.3 -> 5.8
Date: Fri, 07 Dec 2018 23:24:42 +0000
Message-ID: <51683.patch.e44f7214b7ba@nixpkgs.nixlore.dev>
In-Reply-To: <51683@nixpkgs.nixlore.dev>
References: <51683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51683/commits/e44f7214b7ba0313b9c74d1e512fba148302f735
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../net-snmp/0001-no-network-tests.patch      | 122 ++++++++++++++++++
 .../net-snmp/0002-autoconf-version.patch      |   7 +
 .../monitoring/net-snmp/CVE-2018-18065.patch  |  30 -----
 pkgs/servers/monitoring/net-snmp/default.nix  |  39 +++---
 4 files changed, 146 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/servers/monitoring/net-snmp/0001-no-network-tests.patch
 create mode 100644 pkgs/servers/monitoring/net-snmp/0002-autoconf-version.patch
 delete mode 100644 pkgs/servers/monitoring/net-snmp/CVE-2018-18065.patch

diff --git a/pkgs/servers/monitoring/net-snmp/0001-no-network-tests.patch b/pkgs/servers/monitoring/net-snmp/0001-no-network-tests.patch
new file mode 100644
index 000000000000..9b785a475982
--- /dev/null
+++ b/pkgs/servers/monitoring/net-snmp/0001-no-network-tests.patch
@@ -0,0 +1,122 @@
+diff --git a/testing/fulltests/default/T071com2sec6_simple b/testing/fulltests/default/T071com2sec6_simple
+index aceba57..1bcc369 100644
+--- a/testing/fulltests/default/T071com2sec6_simple
++++ b/testing/fulltests/default/T071com2sec6_simple
+@@ -76,9 +76,9 @@ CONFIGAGENT 'com2sec6 t607b a234567890123456789012345678901234567890123456789012
+
+ # 608 Lookup tests, require network access
+ # 608a Test lookup returning a single host
+-CONFIGAGENT 'com2sec6 t608a oneAAAA.net-snmp.org c608a'
++#CONFIGAGENT 'com2sec6 t608a oneAAAA.net-snmp.org c608a'
+ # 608b Test lookup returning multiple hosts
+-CONFIGAGENT 'com2sec6 t608b twoAAAA.net-snmp.org c608b'
++#CONFIGAGENT 'com2sec6 t608b twoAAAA.net-snmp.org c608b'
+
+ # Default agent setup
+ CONFIGAGENT "[snmp] persistentdir $SNMP_TMP_PERSISTENTDIR"
+@@ -133,23 +133,23 @@ SAVECHECKAGENT 'line 27: Error:'
+ SAVECHECKAGENT 'line 28: Error:'
+
+ # 608
+-CHECKAGENT '<"c608a"'
+-if [ "$snmp_last_test_result" -eq 0 ] ; then
+-  CHECKAGENT 'line 29: Error:'
+-  errnum=`expr $errnum - 1`
+-  if [ "$snmp_last_test_result" -ne 1 ] ; then
+-    FINISHED
+-  fi
+-elif [ "$snmp_last_test_result" -ne 1 ] ; then
+-  FINISHED
+-fi
+-
+-CHECKAGENTCOUNT atleastone '<"c608b"'
+-if [ "$snmp_last_test_result" -eq 0 ] ; then
+-  CHECKAGENT 'line 30: Error:'
+-  if [ "$snmp_last_test_result" -eq 1 ] ; then
+-    errnum=`expr $errnum - 1`
+-  fi
+-fi
++#CHECKAGENT '<"c608a"'
++#if [ "$snmp_last_test_result" -eq 0 ] ; then
++#  CHECKAGENT 'line 29: Error:'
++#  errnum=`expr $errnum - 1`
++#  if [ "$snmp_last_test_result" -ne 1 ] ; then
++#    FINISHED
++#  fi
++#elif [ "$snmp_last_test_result" -ne 1 ] ; then
++#  FINISHED
++#fi
++
++#CHECKAGENTCOUNT atleastone '<"c608b"'
++#if [ "$snmp_last_test_result" -eq 0 ] ; then
++#  CHECKAGENT 'line 30: Error:'
++#  if [ "$snmp_last_test_result" -eq 1 ] ; then
++#    errnum=`expr $errnum - 1`
++#  fi
++#fi
+
+ FINISHED
+diff --git a/testing/fulltests/default/T070com2sec_simple b/testing/fulltests/default/T070com2sec_simple
+index 2299a8e..bf87e17 100644
+--- a/testing/fulltests/default/T070com2sec_simple
++++ b/testing/fulltests/default/T070com2sec_simple
+@@ -82,9 +82,9 @@ CONFIGAGENT 'com2sec t407b a2345678901234567890123456789012345678901234567890123
+ 
+ # 408 Lookup tests, require network access
+ # 408a Test lookup returning a single host
+-CONFIGAGENT 'com2sec t408a onea.net-snmp.org c408a'
++#CONFIGAGENT 'com2sec t408a onea.net-snmp.org c408a'
+ # 408a Test lookup returning multiple hosts
+-CONFIGAGENT 'com2sec t408b twoa.net-snmp.org c408b'
++#CONFIGAGENT 'com2sec t408b twoa.net-snmp.org c408b'
+ 
+ # Default agent setup
+ CONFIGAGENT "[snmp] persistentdir $SNMP_TMP_PERSISTENTDIR"
+@@ -134,26 +134,26 @@ SAVECHECKAGENT '<"c406a", 255.255.255.255/255.255.255.255> => "t406a"'
+ SAVECHECKAGENT 'line 30: Error:' # msg from h_strerror so it varies
+ SAVECHECKAGENT 'line 31: Error:' # msg from h_strerror so it varies
+ 
+-CHECKAGENT '<"c408a"'
+-if [ "$snmp_last_test_result" -eq 0 ] ; then
+-  CHECKAGENT 'line 32: Error:'
+-  if [ "$snmp_last_test_result" -ne 1 ] ; then
+-    return_value=1
+-    FINISHED
+-  fi
+-elif [ "$snmp_last_test_result" -ne 1 ] ; then
+-  return_value=1
+-  FINISHED
+-fi
+-
+-CHECKAGENT '<"c408b"'
+-if [ "$snmp_last_test_result" -eq 0 ] ; then
+-  CHECKAGENT 'line 33: Error:'
+-  if [ "$snmp_last_test_result" -ne 1 ] ; then
+-    return_value=1
+-  fi
+-elif [ "$snmp_last_test_result" -ne 1 ] ; then
+-  return_value=1
+-fi
++#CHECKAGENT '<"c408a"'
++#if [ "$snmp_last_test_result" -eq 0 ] ; then
++#  CHECKAGENT 'line 32: Error:'
++#  if [ "$snmp_last_test_result" -ne 1 ] ; then
++#    return_value=1
++#    FINISHED
++#  fi
++#elif [ "$snmp_last_test_result" -ne 1 ] ; then
++#  return_value=1
++#  FINISHED
++#fi
++
++#CHECKAGENT '<"c408b"'
++#if [ "$snmp_last_test_result" -eq 0 ] ; then
++#  CHECKAGENT 'line 33: Error:'
++#  if [ "$snmp_last_test_result" -ne 1 ] ; then
++#    return_value=1
++#  fi
++#elif [ "$snmp_last_test_result" -ne 1 ] ; then
++#  return_value=1
++#fi
+ 
+ FINISHED
diff --git a/pkgs/servers/monitoring/net-snmp/0002-autoconf-version.patch b/pkgs/servers/monitoring/net-snmp/0002-autoconf-version.patch
new file mode 100644
index 000000000000..0ebb1751d6bf
--- /dev/null
+++ b/pkgs/servers/monitoring/net-snmp/0002-autoconf-version.patch
@@ -0,0 +1,7 @@
+diff --git a/dist/autoconf-version b/dist/autoconf-version
+index 264f2ce..5e1b8b0 100644
+--- a/dist/autoconf-version
++++ b/dist/autoconf-version
+@@ -1 +1 @@
+-2.68
++2.69
diff --git a/pkgs/servers/monitoring/net-snmp/CVE-2018-18065.patch b/pkgs/servers/monitoring/net-snmp/CVE-2018-18065.patch
deleted file mode 100644
index c33f7bb03fa8..000000000000
--- a/pkgs/servers/monitoring/net-snmp/CVE-2018-18065.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-commit 7ffb8e25a0db851953155de91f0170e9bf8c457d
-Author: Robert Story <rstory@freesnmp.com>
-Date:   Thu Oct 6 10:43:10 2016 -0400
-
-    CHANGES: BUG: 2743: snmpd crashes when receiving a GetNext PDU with multiple Varbinds
-    
-    skip out-of-range varbinds when calling next handler
-
-diff --git a/agent/helpers/table.c b/agent/helpers/table.c
-index 32a08033a..2666638b5 100644
---- a/agent/helpers/table.c
-+++ b/agent/helpers/table.c
-@@ -340,6 +340,8 @@ table_helper_handler(netsnmp_mib_handler *handler,
-             else if (reqinfo->mode == MODE_GET)
-                 table_helper_cleanup(reqinfo, request,
-                                      SNMP_NOSUCHOBJECT);
-+            else
-+                request->processed = 1; /* skip if next handler called */
-             continue;
-         }
- 
-@@ -409,6 +411,8 @@ table_helper_handler(netsnmp_mib_handler *handler,
-                 else if (reqinfo->mode == MODE_GET)
-                     table_helper_cleanup(reqinfo, request,
-                                          SNMP_NOSUCHOBJECT);
-+                else
-+                    request->processed = 1; /* skip if next handler called */
-                 continue;
-             }
-             /*
diff --git a/pkgs/servers/monitoring/net-snmp/default.nix b/pkgs/servers/monitoring/net-snmp/default.nix
index 0e7a53306eb4..8b03b320d3f7 100644
--- a/pkgs/servers/monitoring/net-snmp/default.nix
+++ b/pkgs/servers/monitoring/net-snmp/default.nix
@@ -1,11 +1,11 @@
-{ stdenv, fetchurl, fetchpatch, autoreconfHook, file, openssl, perl, unzip }:
+{ stdenv, fetchurl, fetchpatch, autoreconfHook, file, openssl, perl, perlPackages, unzip, nettools, ncurses }:
 
 stdenv.mkDerivation rec {
-  name = "net-snmp-5.7.3";
+  name = "net-snmp-5.8";
 
   src = fetchurl {
-    url = "mirror://sourceforge/net-snmp/${name}.zip";
-    sha256 = "0gkss3zclm23zwpqfhddca8278id7pk6qx1mydpimdrrcndwgpz8";
+    url = "mirror://sourceforge/net-snmp/${name}.tar.gz";
+    sha256 = "1pvajzj9gmj56dmwix0ywmkmy2pglh6nny646hkm7ghfhh03bz5j";
   };
 
   patches =
@@ -14,24 +14,12 @@ stdenv.mkDerivation rec {
       inherit name sha256;
     };
   in [
-    (fetchAlpinePatch "CVE-2015-5621.patch" "05098jyvd9ddr5q26z7scbbvk1bk6x4agpjm6pyprvpc1zpi0y09")
-    (fetchAlpinePatch "fix-Makefile-PL.patch" "14ilnkj3cr6mpi242hrmmmv8nv4dj0fdgn42qfk9aa7scwsc0lc7")
     (fetchAlpinePatch "fix-includes.patch" "0zpkbb6k366qpq4dax5wknwprhwnhighcp402mlm7950d39zfa3m")
     (fetchAlpinePatch "netsnmp-swinst-crash.patch" "0gh164wy6zfiwiszh58fsvr25k0ns14r3099664qykgpmickkqid")
-    (fetchAlpinePatch "remove-U64-typedef.patch" "1msxyhcqkvhqa03dwb50288g7f6nbrcd9cs036m9xc8jdgjb8k8j")
-    ./CVE-2018-18065.patch
+    ./0001-no-network-tests.patch
+    ./0002-autoconf-version.patch
   ];
 
-  preConfigure =
-    ''
-      perlversion=$(perl -e 'use Config; print $Config{version};')
-      perlarchname=$(perl -e 'use Config; print $Config{archname};')
-      installFlags="INSTALLSITEARCH=$out/lib/perl5/site_perl/$perlversion/$perlarchname INSTALLSITEMAN3DIR=$out/share/man/man3"
-
-      # http://comments.gmane.org/gmane.network.net-snmp.user/32434
-      substituteInPlace "man/Makefile.in" --replace 'grep -vE' '@EGREP@ -v'
-    '';
-
   configureFlags =
     [ "--with-default-snmp-version=3"
       "--with-sys-location=Unknown"
@@ -39,14 +27,21 @@ stdenv.mkDerivation rec {
       "--with-logfile=/var/log/net-snmpd.log"
       "--with-persistent-directory=/var/lib/net-snmp"
       "--with-openssl=${openssl.dev}"
+      "--disable-embedded-perl"
+      "--without-perl-modules"
     ] ++ stdenv.lib.optional stdenv.isLinux "--with-mnttab=/proc/mounts";
 
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ file perl unzip openssl ];
+  postPatch = ''
+    substituteInPlace testing/fulltests/support/simple_TESTCONF.sh --replace "/bin/netstat" "${nettools}/bin/netstat"
+  '';
 
-  enableParallelBuilding = true;
-  doCheck = false; # fails
+  nativeBuildInputs = [ autoreconfHook nettools ];
+  buildInputs = [ file perl unzip openssl ncurses ];
+  propagatedBuildInputs = with perlPackages; [ perl JSON Tk TermReadKey ];
 
+  enableParallelBuilding = true;
+  doCheck = false;  # tries to use networking
+  
   postInstall = ''
     for f in "$out/lib/"*.la $out/bin/net-snmp-config $out/bin/net-snmp-create-v3-user; do
       sed 's|-L${openssl.dev}|-L${openssl.out}|g' -i $f
