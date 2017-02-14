From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Fix remaining errors, update sources, adapt PAM config
Date: Tue, 14 Feb 2017 12:27:24 +0000
Message-ID: <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
In-Reply-To: <22789@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789/commits/f39db69d2099c45be5c971315b2bbbec39f5ea44
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/ipa.nix                  | 28 ++++++++---------
 nixos/modules/module-list.nix                 |  3 +-
 nixos/modules/security/pam.nix                |  9 ++++--
 pkgs/development/libraries/kerberos/krb5.nix  |  9 +++---
 .../libraries/libverto/default.nix            | 15 ++++++----
 .../python-modules/lesscpy/default.nix        |  4 +--
 .../python-modules/nss/default.nix            |  2 +-
 .../python-modules/pki-core/default.nix       |  9 +++---
 pkgs/servers/dns/bind/default.nix             | 16 ++++------
 pkgs/servers/ldap/389/default.nix             |  4 +--
 pkgs/top-level/all-packages.nix               | 30 +++++--------------
 11 files changed, 57 insertions(+), 72 deletions(-)

diff --git a/nixos/modules/config/ipa.nix b/nixos/modules/config/ipa.nix
index 119f6c71a5f5..99b59768042b 100644
--- a/nixos/modules/config/ipa.nix
+++ b/nixos/modules/config/ipa.nix
@@ -20,9 +20,9 @@ let
   nssDb = pkgs.runCommand "ipa-nssdb" { buildInputs = [ pkgs.nss.tools ]; } ''
     set -x
     mkdir -p $out
-    < /dev/urandom tr -dc '[:print:]' | head -c 40 > $out/pwdfile.txt ||:
-    chmod 600 $out/pwdfile.txt
-    certutil -d $out -N -f $out/pwdfile.txt
+    < /dev/urandom tr -dc '[:print:]' | head -c 40 > $out/pwdfile ||:
+    chmod 600 $out/pwdfile
+    certutil -d $out -N -f $out/pwdfile
     chmod 644 $out/*.db
     certutil -d $out -A -f $out/pwdfile -n "${cfg.realm} IPA CA" -t CT,C,C -i ${cfg.certificate}
   '';
@@ -72,12 +72,6 @@ in {
         description = "Whether to store offline passwords when the server is down.";
       };
 
-      adminUser = mkOption {
-        type = types.str;
-        default = "admin";
-        description = "IPA user with host joining privileges.";
-      };
-
       dyndns = {
         enable = mkOption {
           type = types.bool;
@@ -121,7 +115,7 @@ in {
       }
     ];
 
-    environment.systemPackages = with pkgs; [ freeipa freeipaKerberos freeipaCurl freeipaBind.dnsutils openldap ];
+    environment.systemPackages = with pkgs; [ krb5Full freeipa ];
 
     environment.etc = mkMerge [{
       "ipa/default.conf".text = ''
@@ -182,11 +176,15 @@ in {
         cp ${cfg.certificate} /etc/ipa/ca.crt
       fi
 
-      # Perform ipa-join after all files in /etc are available
-      if [ ! -e /etc/krb5.keytab ]; then
-        echo "Joining IPA domain ${cfg.domain}"
-        ${pkgs.freeipaKerberos}/bin/kinit ${cfg.adminUser}@${cfg.realm} || exit 1
-        ${pkgs.freeipa}/bin/ipa-join || exit 1
+      if [ ! -f /etc/krb5.keytab ]; then
+        cat <<EOF
+
+In order to complete FreeIPA integration, please join the domain by completing the following steps:
+1. Authenticate as an IPA user authorized to join new hosts, e.g. kinit admin@${cfg.realm}
+2. Join the domain and obtain the keytab file: ipa-join
+3. Install the keytab file: sudo install -m 600 krb5.keytab /etc/
+
+EOF
       fi
     '';
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2fb0597c44c6..920a3300a59e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -17,9 +17,8 @@
   ./config/gnu.nix
   ./config/i18n.nix
   ./config/iproute2.nix
-  ./config/krb5/default.nix
   ./config/ipa.nix
-  ./config/krb5.nix
+  ./config/krb5/default.nix
   ./config/ldap.nix
   ./config/networking.nix
   ./config/no-x-libs.nix
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 89e71c5136e4..3403d79846e8 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -356,9 +356,12 @@ let
           # Modules in this block require having the password set in PAM_AUTHTOK.
           # pam_unix is marked as 'sufficient' on NixOS which means nothing will run
           # after it succeeds. Certain modules need to run after pam_unix
-          # prompts the user for password so we run it once with 'required' at an
+          # prompts the user for password so we run it once with 'optional' at an
           # earlier point and it will run again with 'sufficient' further down.
-          # We use try_first_pass the second time to avoid prompting password twice
+          # We use try_first_pass the second time to avoid prompting password twice.
+          # Alternative modules such as pam_sss may also terminate the auth
+          # process succesfully further down the line, using the first password
+          # passed in to pam_unix.
           (optionalString (cfg.unixAuth &&
           (config.security.pam.enableEcryptfs
             || cfg.pamMount
@@ -366,7 +369,7 @@ let
             || cfg.enableGnomeKeyring
             || cfg.googleAuthenticator.enable
             || cfg.duoSecurity.enable)) ''
-              auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth
+              auth optional pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth
               ${optionalString config.security.pam.enableEcryptfs
                 "auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap"}
               ${optionalString cfg.pamMount
diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index 8d2e83b1622c..e434fe6d8e3b 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, perl, yacc, bootstrap_cmds
-, openssl, openldap, libedit, keyutils
-, libverto ? null
+, openssl, openldap, libedit, keyutils, libverto
+, enableSystemVerto ? false
 
 # Extra Arguments
 , type ? ""
@@ -11,7 +11,6 @@
 
 let
   libOnly = type == "lib";
-  withSystemVerto = libverto != null;
 in
 with stdenv.lib;
 stdenv.mkDerivation rec {
@@ -30,7 +29,7 @@ stdenv.mkDerivation rec {
     # krb5's ./configure does not allow passing --enable-shared and --enable-static at the same time.
     # See https://bbs.archlinux.org/viewtopic.php?pid=1576737#p1576737
     ++ optional staticOnly [ "--enable-static" "--disable-shared" ]
-    ++ optional withSystemVerto "--with-system-verto"
+    ++ optional enableSystemVerto "--with-system-verto"
     ++ optional stdenv.isFreeBSD ''WARN_CFLAGS=""''
     ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform)
        [ "krb5_cv_attr_constructor_destructor=yes,yes"
@@ -45,7 +44,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl ]
     ++ optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.libc != "bionic" && !(stdenv.hostPlatform.useLLVM or false)) [ keyutils ]
-    ++ optional withSystemVerto libverto
+    ++ optional enableSystemVerto libverto
     ++ optionals (!libOnly) [ openldap libedit ];
 
   preConfigure = "cd ./src";
diff --git a/pkgs/development/libraries/libverto/default.nix b/pkgs/development/libraries/libverto/default.nix
index e4315e3effbd..5d1058cf930b 100644
--- a/pkgs/development/libraries/libverto/default.nix
+++ b/pkgs/development/libraries/libverto/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, glib, libev, libevent, tevent, talloc }:
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib, libev, libevent, tevent, talloc }:
 
 let
   name = "libverto-${version}";
@@ -8,13 +8,16 @@ stdenv.mkDerivation {
   inherit name;
   inherit version;
 
-  src = fetchurl {
-    url = "https://fedorahosted.org/releases/l/i/libverto/${name}.tar.gz";
-    sha256 = "17hwr55ga0rkm5cnyfiipyrk9n372x892ph9wzi88j2zhnisdv0p";
+  src = fetchFromGitHub {
+    owner = "latchset";
+    repo = "libverto";
+    rev = version;
+    sha256 = "1wis97l2f265bq6ps1b4yjblll7pa2xsckq3kjblv1djg71brmbr";
   };
 
   patches = [ ./libverto-0.2.6-exec-prefix.patch ];
-  
+
+  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ pkgconfig glib libev libevent tevent talloc ];
 
   meta = with stdenv.lib; {
@@ -28,7 +31,7 @@ stdenv.mkDerivation {
       async api which allows the library to expose asynchronous interfaces and
       offload the choice of the main loop to the application.
     '';
-    homepage = https://fedorahosted.org/libverto/;
+    homepage = https://github.com/latchset/libverto/;
     license = licenses.mit;
     maintainers = [ maintainers.e-user ];
   };
diff --git a/pkgs/development/python-modules/lesscpy/default.nix b/pkgs/development/python-modules/lesscpy/default.nix
index 16e787b082d0..8c9de6a84399 100644
--- a/pkgs/development/python-modules/lesscpy/default.nix
+++ b/pkgs/development/python-modules/lesscpy/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname   = "lesscpy";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1dcql1bgh70a9avbx9b8mq9gzdp76v8bszlik96x3rf6xxbjfmaw";
+    sha256 = "1bbjag13kawnjdn7q4flfrkd0a21rgn9ycfqsgfdmg658jsx1ipk";
   };
 
   checkInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/nss/default.nix b/pkgs/development/python-modules/nss/default.nix
index 9978add20386..34180319f429 100644
--- a/pkgs/development/python-modules/nss/default.nix
+++ b/pkgs/development/python-modules/nss/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   checkPhase = ''
     export PYTHONPATH=$(echo $(pwd)/build/lib.*):$PYTHONPATH
-    $PYTHON test/run_tests
+    python test/run_tests
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/python-modules/pki-core/default.nix b/pkgs/development/python-modules/pki-core/default.nix
index b8a082275f54..553b5ccebc17 100644
--- a/pkgs/development/python-modules/pki-core/default.nix
+++ b/pkgs/development/python-modules/pki-core/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, buildPythonPackage, sphinx, rpmextract, nss, requests2,
+{ stdenv, fetchurl, buildPythonPackage, sphinx, rpmextract, nss, requests,
   six }:
 
 buildPythonPackage rec {
@@ -22,14 +22,15 @@ buildPythonPackage rec {
 
   patchFlags = "-p1 -F 3";
 
-  buildInputs = [ sphinx rpmextract ];
-  propagatedBuildInputs = [ nss requests2 six ];
+  nativeBuildInputs = [ rpmextract ];
+  buildInputs = [ sphinx ];
+  propagatedBuildInputs = [ nss requests six ];
 
   unpackPhase = ''
     rpmextract $src
     tar -xf ${name}.tar.gz
     mv *.patch ${name}/
-    mkdir ${name}/specs 
+    mkdir ${name}/specs
     mv pki-core.spec ${name}/specs/
   '';
 
diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index a5e8b083eb58..d905ca611efc 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -3,16 +3,14 @@
 , libcap, libtool, libxml2, openssl
 , enablePython ? config.bind.enablePython or false, python3 ? null
 , enableSeccomp ? false, libseccomp ? null, buildPackages
-, kerberos ? null
+, enableGSSAPI ? true, kerberos ? null
 }:
 
 assert enableSeccomp -> libseccomp != null;
 assert enablePython -> python3 != null;
+assert enableGSSAPI -> kerberos != null;
 
-let
-  version = "9.12.4-P1";
-  withGSSAPI = kerberos != null;
-in
+let version = "9.12.4-P1"; in
 
 stdenv.mkDerivation rec {
   name = "bind-${version}";
@@ -41,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ libtool libxml2 openssl ]
     ++ lib.optional stdenv.isLinux libcap
     ++ lib.optional enableSeccomp libseccomp
-    ++ stdenv.lib.optional withGSSAPI kerberos
+    ++ lib.optional enableGSSAPI kerberos
     ++ lib.optional enablePython (python3.withPackages (ps: with ps; [ ply ]));
 
   STD_CDEFINES = [ "-DDIG_SIGCHASE=1" ]; # support +sigchase
@@ -68,11 +66,9 @@ stdenv.mkDerivation rec {
     "--with-gost"
     "--without-eddsa"
     "--with-aes"
+    (if enableGSSAPI then "--with-gssapi=${kerberos}" else "--without-gssapi")
   ] ++ lib.optional stdenv.isLinux "--with-libcap=${libcap.dev}"
-    ++ lib.optional enableSeccomp "--enable-seccomp"
-    ++ (if withGSSAPI then ["--with-gssapi=${kerberos}"] else ["--without-gssapi"]);
-    "--without-python"
-  ]
+    ++ lib.optional enableSeccomp "--enable-seccomp";
 
   postInstall = ''
     moveToOutput bin/bind9-config $dev
diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index 3afbfbbd224b..1e994e922908 100644
--- a/pkgs/servers/ldap/389/default.nix
+++ b/pkgs/servers/ldap/389/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, perl, pam, nspr, nss, openldap
-, db, cyrus_sasl, svrcore, icu, net_snmp, kerberos, pcre, perlPackages
+, db, cyrus_sasl, svrcore, icu, net_snmp, kerberos, pcre, perlPackages, openssl
 }:
 let
   version = "1.3.5.19";
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
     perl pam nspr nss openldap db cyrus_sasl svrcore icu
-    net_snmp kerberos pcre
+    net_snmp kerberos pcre openssl
   ] ++ (with perlPackages; [ MozillaLdap NetAddrIP DBFile ]);
 
   # TODO: Fix bin/ds-logpipe.py, bin/logconv, bin/cl-dump
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54ec191049ce..1c629fef5498 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -281,6 +281,8 @@ in
         fetchurl = stdenv.fetchurlBoot;
         inherit pkgconfig perl openssl;
         keyutils = buildPackages.keyutils.override { fetchurl = stdenv.fetchurlBoot; };
+        # Prevent circular dependency
+        enableSystemVerto = false;
       };
       nghttp2 = buildPackages.nghttp2.override {
         fetchurl = stdenv.fetchurlBoot;
@@ -10166,31 +10168,14 @@ in
 
   freeimage = callPackage ../development/libraries/freeimage { };
 
-  freeipaKerberos = krb5Full.override { inherit libverto; };
-
-  freeipaKerberosLib = freeipaKerberos.override { type = "lib"; };
-
-  freeipaCurl = curl.override {
-    gssSupport = true;
-    gss = krb5Full;
-  };
-
-  freeipaBind = bind.override { kerberos = freeipaKerberosLib; };
-
-  freeipaSamba = samba4.override {
-    enableLDAP = true;
-    kerberos = freeipaKerberosLib;
-  };
-
   freeipa = callPackage ../os-specific/linux/freeipa {
-    kerberos = freeipaKerberos;
+    kerberos = krb5Full;
     sasl = cyrus_sasl;
-    # ipa-join requires curl with krb5 GSSAPI delegation
-    curl = freeipaCurl;
     pyhbac = sssd;
-    dirsrv = pkgs."389-ds-base";
-    samba = freeipaSamba;
-    bind = freeipaBind;
+    dirsrv = _389-ds-base;
+    samba = samba4.override {
+      enableLDAP = true;
+    };
   };
 
   freetts = callPackage ../development/libraries/freetts { };
@@ -10893,6 +10878,7 @@ in
 
   krb5 = callPackage ../development/libraries/kerberos/krb5.nix {
     inherit (buildPackages.darwin) bootstrap_cmds;
+    enableSystemVerto = true;
   };
   krb5Full = krb5;
   libkrb5 = krb5.override { type = "lib"; };
