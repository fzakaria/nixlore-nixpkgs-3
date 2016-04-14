From: "Ben Booth" <benwbooth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sssd: init at 1.13.3
Date: Thu, 14 Apr 2016 17:44:34 +0000
Message-ID: <14697.patch.2c0351afea2e@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697/commits/2c0351afea2eb0016de7358975740b23fdc6701c
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nsswitch.nix       |  8 +--
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/security/pam.nix          |  9 ++++
 nixos/modules/services/misc/sssd.nix    | 31 ++++++++++++
 pkgs/os-specific/linux/sssd/default.nix | 65 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  5 ++
 6 files changed, 116 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/misc/sssd.nix
 create mode 100644 pkgs/os-specific/linux/sssd/default.nix

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index a39c2895bf84..c9c9a54402ce 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -9,6 +9,7 @@ let
   inherit (config.services.avahi) nssmdns;
   inherit (config.services.samba) nsswins;
   ldap = config.users.ldap.enable;
+  sssd = config.services.sssd.enable;
 
 in
 
@@ -41,14 +42,15 @@ in
     # should define an option used by this module.
     environment.etc."nsswitch.conf".text =
       ''
-        passwd:    files ${optionalString ldap "ldap"}
-        group:     files ${optionalString ldap "ldap"}
-        shadow:    files ${optionalString ldap "ldap"}
+        passwd:    files ${optionalString ldap "ldap"} ${optionalString sssd "sss"}
+        group:     files ${optionalString ldap "ldap"} ${optionalString sssd "sss"}
+        shadow:    files ${optionalString ldap "ldap"} ${optionalString sssd "sss"}
         hosts:     files ${optionalString nssmdns "mdns_minimal [NOTFOUND=return]"} dns ${optionalString nssmdns "mdns"} ${optionalString nsswins "wins"} myhostname mymachines
         networks:  files dns
         ethers:    files
         services:  files
         protocols: files
+        automount: files ${optionalString ldap "ldap"} ${optionalString sssd "sss"}
       '';
 
     # Systemd provides nss-myhostname to ensure that our hostname
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5b3d19e0bbaf..7f49efde6b6d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -246,6 +246,7 @@
   ./services/misc/rogue.nix
   ./services/misc/siproxd.nix
   ./services/misc/spice-vdagentd.nix
+  ./services/misc/sssd.nix
   ./services/misc/subsonic.nix
   ./services/misc/sundtek.nix
   ./services/misc/svnserve.nix
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 021c561af759..9d6f2a98bae4 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -223,6 +223,8 @@ let
           account sufficient pam_unix.so
           ${optionalString config.users.ldap.enable
               "account sufficient ${pam_ldap}/lib/security/pam_ldap.so"}
+          ${optionalString config.services.sssd.enable
+              "account sufficient ${pkgs.sssd}/lib/security/pam_sss.so"}
           ${optionalString config.krb5.enable
               "account sufficient ${pam_krb5}/lib/security/pam_krb5.so"}
 
@@ -263,6 +265,8 @@ let
               "auth sufficient ${pkgs.oathToolkit}/lib/security/pam_oath.so window=${toString oath.window} usersfile=${toString oath.usersFile} digits=${toString oath.digits}"}
           ${optionalString config.users.ldap.enable
               "auth sufficient ${pam_ldap}/lib/security/pam_ldap.so use_first_pass"}
+          ${optionalString config.services.sssd.enable
+              "auth sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_first_pass"}
           ${optionalString config.krb5.enable ''
             auth [default=ignore success=1 service_err=reset] ${pam_krb5}/lib/security/pam_krb5.so use_first_pass
             auth [default=die success=done] ${pam_ccreds}/lib/security/pam_ccreds.so action=validate use_first_pass
@@ -278,6 +282,8 @@ let
               "password optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
           ${optionalString config.users.ldap.enable
               "password sufficient ${pam_ldap}/lib/security/pam_ldap.so"}
+          ${optionalString config.services.sssd.enable
+              "password sufficient ${pkgs.sssd}/lib/security/pam_sss.so use_authtok"}
           ${optionalString config.krb5.enable
               "password sufficient ${pam_krb5}/lib/security/pam_krb5.so use_first_pass"}
           ${optionalString config.services.samba.syncPasswordsByPam
@@ -298,6 +304,8 @@ let
               "session optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"}
           ${optionalString config.users.ldap.enable
               "session optional ${pam_ldap}/lib/security/pam_ldap.so"}
+          ${optionalString config.services.sssd.enable
+              "session optional ${pkgs.sssd}/lib/security/pam_sss.so"}
           ${optionalString config.krb5.enable
               "session optional ${pam_krb5}/lib/security/pam_krb5.so"}
           ${optionalString cfg.otpwAuth
@@ -435,6 +443,7 @@ in
       # Include the PAM modules in the system path mostly for the manpages.
       [ pkgs.pam ]
       ++ optional config.users.ldap.enable pam_ldap
+      ++ optionals config.services.sssd.enable [ pkgs.sssd ]
       ++ optionals config.krb5.enable [pam_krb5 pam_ccreds]
       ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
       ++ optionals config.security.pam.oath.enable [ pkgs.oathToolkit ]
diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
new file mode 100644
index 000000000000..1cabd4bd175f
--- /dev/null
+++ b/nixos/modules/services/misc/sssd.nix
@@ -0,0 +1,31 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.sssd;
+in {
+  options = {
+    services.sssd = {
+      enable = mkEnableOption "Whether to enable the System Security Services daemon.";
+    };
+  };
+  config = mkIf cfg.enable {
+    systemd.services.sssd = {
+      description = "System Security Services Daemon";
+      wantedBy    = [ "multi-user.target" ];
+      before = [ "systemd-user-sessions.service" "nss-user-lookup.target" ];
+      after = [ "network-online.target" ];
+      requires = [ "network-online.target" ];
+      wants = [ "nss-user-lookup.target" ];
+      script = ''
+        export LDB_MODULES_PATH+="''${LDB_MODULES_PATH+:}${pkgs.ldb}/modules/ldb:${pkgs.sssd}/modules/ldb"
+        mkdir -p /var/lib/sss/{pubconf,db,mc,pipes,gpo_cache} /var/lib/sss/pipes/private /var/lib/sss/pubconf/krb5.include.d
+        "${pkgs.sssd}/bin/sssd" -D
+      '';
+      serviceConfig = {
+        Type = "forking";
+        PIDFile = "/run/sssd.pid";
+      };
+    };
+
+  };
+}
diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
new file mode 100644
index 000000000000..0243baeab309
--- /dev/null
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -0,0 +1,65 @@
+{ stdenv, fetchurl, pkgs, augeas, bind, c-ares, cyrus_sasl, ding-libs, libnl,
+  libunistring, nss, samba, libnfsidmap, doxygen, python, python3,
+  pam, popt, talloc, tdb, tevent, pkgconfig, ldb, openldap, pcre, kerberos,
+  cifs_utils, glib, keyutils, dbus, fakeroot, libxslt, libxml2,
+  docbook_xml_xslt, ldap, systemd, nspr, check, cmocka,
+  uid_wrapper, nss_wrapper, docbook_xml_dtd_44, ncurses, Po4a }:
+
+let
+  name = "sssd";
+  version = "1.13.3";
+in stdenv.mkDerivation {
+  inherit name;
+  inherit version;
+
+  src = fetchurl {
+    url = "https://fedorahosted.org/released/${name}/${name}-${version}.tar.gz";
+    sha256 = "3fd8fe8e6ee9f50b33eecd1bcccfaa44791f30d4e5f3113ba91457ba5f411f85";
+  };
+
+  preConfigure = ''
+    cd "$NIX_BUILD_TOP/$name-$version"
+    for f in "''${source[@]}"; do
+      if [[ $f == *.patch ]]; then
+        patch -p1 < "$NIX_BUILD_TOP/$name-$version/$f"
+      fi
+    done
+
+    export SGML_CATALOG_FILES="${pkgs.docbook_xml_xslt}/share/xml/docbook-xsl/catalog.xml:${pkgs.docbook_xml_dtd_44}/xml/dtd/docbook/catalog.xml"
+    export PYTHONPATH=${ldap}/lib/python2.7/site-packages
+    export PATH=$PATH:${pkgs.openldap}/libexec
+    export CPATH=${pkgs.libxml2}/include/libxml2
+
+    configureFlags="--prefix=$out --sysconfdir=/etc --localstatedir=/var --enable-pammoddir=$out/lib/security --with-os=fedora --with-pid-path=/run --with-python2-bindings --with-python3-bindings --with-syslog=journald --without-selinux --without-semanage --with-xml-catalog-path=''${SGML_CATALOG_FILES%%:*} --with-ldb-lib-dir=$out/modules/ldb"
+  '';
+
+  enableParallelBuilding = true;
+  buildInputs = [ augeas bind c-ares cyrus_sasl ding-libs libnl libunistring nss
+                  samba libnfsidmap doxygen python python3 popt
+                  talloc tdb tevent pkgconfig ldb pam openldap pcre kerberos
+                  cifs_utils glib keyutils dbus fakeroot libxslt libxml2
+                  ldap systemd nspr check cmocka uid_wrapper
+                  nss_wrapper ncurses Po4a ];
+
+  buildPhase = ''
+    cd "$NIX_BUILD_TOP/$name-$version"
+    substituteInPlace config.h --replace "<HAVE_KRB5_SET_TRACE_CALLBACK>" ""
+    make SGML_CATALOG_FILES="$SGML_CATALOG_FILES"
+  '';
+
+  installPhase = ''
+    cd "$NIX_BUILD_TOP/$name-$version"
+    make SGML_CATALOG_FILES="$SGML_CATALOG_FILES" sysconfdir="$out/etc" localstatedir="$out/var" pidpath="$out/run" sss_statedir="$out/var/lib/sss" logpath="$out/var/log/sssd" pubconfpath="$out/var/lib/sss/pubconf" dbpath="$out/var/lib/sss/db" mcpath="$out/var/lib/sss/mc" pipepath="$out/var/lib/sss/pipes" gpocachepath="$out/var/lib/sss/gpo_cache" initdir="$out/rc.d/init.d" install
+    rm -rf "$out"/run
+    rm -rf "$out"/rc.d
+    rm -f "$out"/modules/ldb/memberof.la
+    find "$out" -depth -type d -exec rmdir --ignore-fail-on-non-empty {} \;
+  '';
+
+  meta = {
+    inherit version;
+    description = "System Security Services Daemon";
+    homepage = https://fedorahosted.org/sssd/;
+    license = stdenv.lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78869934b679..17fc1f7a3cea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3571,6 +3571,11 @@ in
 
   ding-libs = callPackage ../tools/misc/ding-libs { };
 
+  sssd = callPackage ../os-specific/linux/sssd {
+    inherit (perlPackages) Po4a;
+    inherit (python27Packages) ldap;
+  };
+
   vtun = callPackage ../tools/networking/vtun { };
 
   weather = callPackage ../applications/misc/weather { };
