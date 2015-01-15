From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] heimdal: 1.5.3 -> 2015-05-26
Date: Thu, 15 Jan 2015 22:47:58 +0000
Message-ID: <5796.patch.1e14f0a055d9@nixpkgs.nixlore.dev>
In-Reply-To: <5796@nixpkgs.nixlore.dev>
References: <5796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5796/commits/1e14f0a055d987ab2beb0fc943b3aab02e9dc7cb
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kerberos/heimdal.nix            | 139 +++++++++++-------
 pkgs/top-level/all-packages.nix               |   3 +
 2 files changed, 88 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
index 6050891ba272..dd1f7afdf237 100644
--- a/pkgs/development/libraries/kerberos/heimdal.nix
+++ b/pkgs/development/libraries/kerberos/heimdal.nix
@@ -1,95 +1,126 @@
-{ stdenv, fetchurl, pkgconfig, flex, yacc
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, python, perl, yacc, flex
+, texinfo ? null, perlPackages
 
 # Optional Dependencies
 , openldap ? null, libcap_ng ? null, sqlite ? null, openssl ? null, db ? null
 , readline ? null, libedit ? null, pam ? null
 
-#, readline, openldap, libcap_ng
-#, sqlite, db, ncurses, openssl, cyrus_sasl
+# Extra Args
+, prefix ? ""
 }:
 
 with stdenv;
-with stdenv.lib;
 let
-  optOpenldap = shouldUsePkg openldap;
+  libOnly = prefix == "lib";
+
+  optTexinfo = if libOnly then null else shouldUsePkg texinfo;
+  optOpenldap = if libOnly then null else shouldUsePkg openldap;
   optLibcap_ng = shouldUsePkg libcap_ng;
   optSqlite = shouldUsePkg sqlite;
   optOpenssl = shouldUsePkg openssl;
   optDb = shouldUsePkg db;
   optReadline = shouldUsePkg readline;
   optLibedit = shouldUsePkg libedit;
-  optPam = shouldUsePkg pam;
+  optPam = if libOnly then null else shouldUsePkg pam;
+
+  lineParserStr = if optLibedit != null then "libedit"
+    else if optReadline != null then "readline"
+    else "no";
+
+  lineParserInputs = {
+    "libedit" = [ optLibedit ];
+    "readline" = [ optReadline ];
+    "no" = [ ];
+  }.${lineParserStr};
 in
+with stdenv.lib;
 stdenv.mkDerivation rec {
-  name = "heimdal-1.5.3";
-
-  src = fetchurl {
-    urls = [
-      "http://www.h5l.org/dist/src/${name}.tar.gz"
-      "http://ftp.pdc.kth.se/pub/heimdal/src/${name}.tar.gz"
-    ];
-    sha256 = "19gypf9vzfrs2bw231qljfl4cqc1riyg0ai0xmm1nd1wngnpphma";
+  name = "${prefix}heimdal-${version}";
+  version = "2015-05-26";
+
+  src = fetchFromGitHub {
+    owner = "heimdal";
+    repo = "heimdal";
+    rev = "50e2a5ce95f42d4963d359c27a832e61991a12b1";
+    sha256 = "10104vm192r1i7ccs1fan16h9n31saaswsmywmrb0cxc7jv3rj8x";
   };
 
-  nativeBuildInputs = [ pkgconfig flex yacc ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig python perl yacc flex optTexinfo ]
+    ++ (with perlPackages; [ JSON ]);
   buildInputs = [
-    optOpenldap optLibcap_ng optSqlite optOpenssl optDb optReadline optLibedit
-    optPam
-  ];
+    optOpenldap optLibcap_ng optSqlite optOpenssl optDb optPam
+  ] ++ lineParserInputs;
 
   configureFlags = [
-    (mkOther                         "sysconfdir"            "/etc")
-    (mkOther                         "localstatedir"         "/var")
-    (mkWith   (optOpenldap != null)  "openldap"              optOpenldap)
-    (mkEnable (optOpenldap != null)  "hdb-openldap-module"   null)
-    (mkEnable true                   "pk-init"               null)
-    (mkEnable true                   "digest"                null)
-    (mkEnable true                   "kx509"                 null)
-    (mkWith   (optLibcap_ng != null) "capng"                 null)
-    (mkWith   (optSqlite != null)    "sqlite3"               sqlite)
-    (mkEnable (optSqlite != null)    "sqlite-cache"          null)
-    (mkWith   false                  "libintl"               null)               # TODO libintl fix
-    (mkWith   true                   "hdbdir"                "/var/lib/heimdal")
-    (mkWith   (optOpenssl != null)   "openssl"               optOpenssl)
-    (mkEnable true                   "pthread-support"       null)
-    (mkEnable false                  "dce"                   null)               # TODO: Add support
-    (mkEnable true                   "afs-support"           null)
-    (mkWith   (optDb != null)        "berkeley-db"           optDb)
-    (mkEnable false                  "nmdb"                  null)
-    (mkEnable false                  "developer"             null)
-    (mkWith   true                   "ipv6"                  null)
-    (mkEnable false                  "socket-wrapper"        null)
-    (mkEnable true                   "otp"                   null)
-    (mkEnable false                  "osfc2"                 null)
-    (mkEnable true                   "mmap"                  null)
-    (mkEnable true                   "afs-string-to-key"     null)
-    (mkWith   (optReadline != null)  "readline"              optReadline)
-    (mkWith   (optLibedit != null)   "libedit"               optLibedit)
-    (mkWith   false                  "x"                     null)
-    (mkEnable true                   "kcm"                   null)
-    (mkEnable true                   "heimdal-documentation" null)
+    (mkOther                                "sysconfdir"            "/etc")
+    (mkOther                                "localstatedir"         "/var")
+    (mkWith   (optOpenldap != null)         "openldap"              optOpenldap)
+    (mkEnable (optOpenldap != null)         "hdb-openldap-module"   null)
+    (mkEnable true                          "pk-init"               null)
+    (mkEnable true                          "digest"                null)
+    (mkEnable true                          "kx509"                 null)
+    (mkWith   (optLibcap_ng != null)        "capng"                 null)
+    (mkWith   (optSqlite != null)           "sqlite3"               sqlite)
+    (mkEnable (optSqlite != null)           "sqlite-cache"          null)
+    (mkWith   false                         "libintl"               null)               # TODO libintl fix
+    (mkWith   true                          "hdbdir"                "/var/lib/heimdal")
+    (mkEnable false                         "dce"                   null)               # TODO: Add support
+    (mkEnable (!libOnly)                    "afs-support"           null)
+    (mkEnable true                          "mmap"                  null)
+    (mkEnable (!libOnly)                    "afs-string-to-key"     null)
+    (mkWith   (lineParserStr == "readline") "readline"              optReadline)
+    (mkWith   (lineParserStr == "libedit")  "libedit"               optLibedit)
+    (mkWith   false                         "hesiod"                null)
+    (mkEnable (!libOnly)                    "kcm"                   null)
+    (mkEnable (optTexinfo != null)          "heimdal-documentation" null)
+    (mkWith   true                          "ipv6"                  null)
+    (mkEnable true                          "pthread-support"       null)
+    (mkEnable false                         "osfc2"                 null)
+    (mkEnable false                         "socket-wrapper"        null)
+    (mkEnable (!libOnly)                    "otp"                   null)
+    (mkEnable false                         "developer"             null)
+    (mkWith   (optDb != null)               "berkeley-db"           optDb)
+    (mkEnable true                          "ndbm-db"               null)
+    (mkEnable false                         "mdb-db"                null)
+    (mkWith   (optOpenssl != null)          "openssl"               optOpenssl)
   ];
 
-  preConfigure = ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -pthread"
+  buildPhase = optionalString libOnly ''
+    (cd include; make -j $NIX_BUILD_CORES)
+    (cd lib; make -j $NIX_BUILD_CORES)
+    (cd tools; make -j $NIX_BUILD_CORES)
+    (cd include/hcrypto; make -j $NIX_BUILD_CORES)
+    (cd lib/hcrypto; make -j $NIX_BUILD_CORES)
+  '';
+
+  installPhase = optionalString libOnly ''
+    (cd include; make -j $NIX_BUILD_CORES install)
+    (cd lib; make -j $NIX_BUILD_CORES install)
+    (cd tools; make -j $NIX_BUILD_CORES install)
+    (cd include/hcrypto; make -j $NIX_BUILD_CORES install)
+    (cd lib/hcrypto; make -j $NIX_BUILD_CORES install)
+    rm -rf $out/{libexec,sbin,share}
+    find $out/bin -type f | grep -v 'krb5-config' | xargs rm
   '';
 
   # We need to build hcrypt for applications like samba
   postBuild = ''
-    (cd lib/hcrypto; make)
-    (cd include/hcrypto; make)
+    (cd include/hcrypto; make -j $NIX_BUILD_CORES)
+    (cd lib/hcrypto; make -j $NIX_BUILD_CORES)
   '';
 
   postInstall = ''
     # Install hcrypto
-    (cd lib/hcrypto; make install)
-    (cd include/hcrypto; make install)
+    (cd include/hcrypto; make -j $NIX_BUILD_CORES install)
+    (cd lib/hcrypto; make -j $NIX_BUILD_CORES install)
 
     # Doesn't succeed with --libexec=$out/sbin, so
     mv "$out/libexec/"* $out/sbin/
     rmdir $out/libexec
   '';
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "an implementation of Kerberos 5 (and some more stuff) largely written in Sweden";
     license = licenses.bsd3;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bee00851e62..cbac4657cf2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6333,6 +6333,9 @@ let
   kerberos = libkrb5;
 
   heimdal = callPackage ../development/libraries/kerberos/heimdal.nix { };
+  libheimdal = heimdal.override {
+    prefix = "lib";
+  };
 
   harfbuzz = callPackage ../development/libraries/harfbuzz { };
   harfbuzz-icu = callPackage ../development/libraries/harfbuzz {
