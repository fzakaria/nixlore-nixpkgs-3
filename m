From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] experimental/cups-1.6-and-1.7
Date: Sat, 26 Oct 2013 11:43:26 +0000
Message-ID: <1120.patch.01ffd90ddaa3@nixpkgs.nixlore.dev>
In-Reply-To: <1120@nixpkgs.nixlore.dev>
References: <1120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1120/commits/01ffd90ddaa3dde6e30c09220f42cfe8ed110b09
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opt-out cups update:

The new cupsd-1.6.nix file is default, you can still uncomment the old one.
Both module have a new option "cupsPackages" which is the way to specifiy which
cups/ghostscript versions to use.

1.6.4+ comes with some changes:
- default filter chain is PDF, gs is only used for gs printers
- some stuff has been moved into cupsFilters and is maintained by
  openprinting now
- cups has 2 configuration files now
- some more less important changes such as compressing print files sent over
  the network and whatnot (I didn't test them)

Issues:
- printing test pages does not work yet

fixes:
- printing on canon-bjc like printers using gutentprint drivers.
  1.5.4 only prints 30% of page for whatever reason.

new packages: ijs, qpdf
ghostscript: get back the update which got reverted while keeping the old version

This includes b96fc98306a pull/1115
---
 nixos/modules/module-list.nix                 |   3 +-
 nixos/modules/services/printing/cupsd-1.6.nix | 310 ++++++++++++++++++
 nixos/modules/services/printing/cupsd.nix     |  50 ++-
 pkgs/development/libraries/ijs/default.nix    |  26 ++
 pkgs/development/libraries/qpdf/default.nix   |  36 ++
 pkgs/misc/cups/default.nix                    | 132 ++++++--
 pkgs/misc/cups/filters.nix                    |  66 ++++
 pkgs/misc/ghostscript/default.nix             |  78 +++--
 pkgs/top-level/all-packages.nix               |  28 +-
 9 files changed, 668 insertions(+), 61 deletions(-)
 create mode 100644 nixos/modules/services/printing/cupsd-1.6.nix
 create mode 100644 pkgs/development/libraries/ijs/default.nix
 create mode 100644 pkgs/development/libraries/qpdf/default.nix
 create mode 100644 pkgs/misc/cups/filters.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa4bada8b28b..ab885582af99 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -196,7 +196,8 @@
   ./services/networking/wicd.nix
   ./services/networking/wpa_supplicant.nix
   ./services/networking/xinetd.nix
-  ./services/printing/cupsd.nix
+  # ./services/printing/cupsd.nix
+  ./services/printing/cupsd-1.6.nix
   ./services/scheduling/atd.nix
   ./services/scheduling/cron.nix
   ./services/scheduling/fcron.nix
diff --git a/nixos/modules/services/printing/cupsd-1.6.nix b/nixos/modules/services/printing/cupsd-1.6.nix
new file mode 100644
index 000000000000..92d81b5e02f6
--- /dev/null
+++ b/nixos/modules/services/printing/cupsd-1.6.nix
@@ -0,0 +1,310 @@
+{ config, pkgs, ... }:
+
+/* Major changes compared to 1.5.4:
+   cups.conf has been split into cups.conf and cups-files.conf
+   See conf.c
+
+   Default filter chain is PDF ? when did this change happen?
+
+  filters have been split into extra package => cupsFilters.
+  They build but cause collisions
+
+  TODO: 
+    I've moved all settings to cups-files.conf but didn't check which new
+    options exist and should be set.
+
+    Adding USB printers only works when allowing access to the USB device:
+
+    chmod 777 /dev/bus/usb/002/003  The 002 003 numbers can be determined by
+    lsusb easily
+
+    Printing the CUPS test page doesn't work yet (fix filters, in which way?)
+
+  Note: 1.7 does only contain small changes such as compressing print files
+  when sending them over the network - so probably upgrading version
+  will just work
+*/
+
+with pkgs.lib;
+
+let
+
+  cfg = config.services.printing;
+
+  inherit (cfg) cupsPackages;
+
+  gutenprintPackageList = optional (cfg.gutenprintPackage != null) cfg.gutenprintPackage;
+
+  additionalBackends = pkgs.runCommand "additional-cups-backends" { }
+    ''
+      mkdir -p $out
+      if [ ! -e ${cupsPackages.cups}/lib/cups/backend/smb ]; then
+        mkdir -p $out/lib/cups/backend
+        ln -sv ${cupsPackages.samba}/bin/smbspool $out/lib/cups/backend/smb
+      fi
+
+      # Provide support for printing via HTTPS.
+      if [ ! -e ${cupsPackages.cups}/lib/cups/backend/https ]; then
+        mkdir -p $out/lib/cups/backend
+        ln -sv ${cupsPackages.cups}/lib/cups/backend/ipp $out/lib/cups/backend/https
+      fi
+
+      # Import filter configuration from Ghostscript.
+      mkdir -p $out/share/cups/mime/
+      ln -v -s "${cupsPackages.ghostscript}/etc/cups/"* $out/share/cups/mime/
+    '';
+
+  # Here we can enable additional backends, filters, etc. that are not
+  # part of CUPS itself, e.g. the SMB backend is part of Samba.  Since
+  # we can't update ${cups}/lib/cups itself, we create a symlink tree
+  # here and add the additional programs.  The ServerBin directive in
+  # cupsd.conf tells cupsd to use this tree.
+  bindir = pkgs.buildEnv {
+    name = "cups-progs";
+    paths = cfg.drivers;
+    pathsToLink = [ "/lib/cups" "/share/cups" "/bin" ];
+    postBuild = cfg.bindirCmds;
+    ignoreCollisions = true;
+  };
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+    services.printing = {
+
+      enable = mkOption {
+        default = false;
+        description = ''
+          Whether to enable printing support through the CUPS daemon.
+        '';
+      };
+
+      bindirCmds = mkOption {
+        default = "";
+        description = ''
+          Additional commands executed while creating the directory
+          containing the CUPS server binaries.
+        '';
+      };
+
+      cupsdConf = mkOption {
+        default = "";
+        example =
+          ''
+            BrowsePoll cups.example.com
+            LogLevel debug
+          '';
+        description = ''
+          The contents of the configuration file of the CUPS daemon
+          (<filename>cupsd.conf</filename>).
+        '';
+      };
+
+      cupsFilesConf = mkOption {
+        default = "";
+        example =
+          ''
+          ServerRoot /etc/cups
+          '';
+        description = ''
+          The contents of the configuration file of the CUPS daemon
+          (<filename>cups-files.conf</filename>).
+        '';
+      };
+
+      gutenprintPackage = mkOption {
+        default = null;
+        description = ''
+          Enable gutenprint by setting this options to config.services.printing.cupsPackages.gutenprint(CVS).
+          Unless this setting is null (default) gutenprint.ppds will be symlinked to /run/current-system/sw/ppds/.
+          When installing a new printer in cupsd web interface select the matching ppd file.
+        '';
+      };
+
+      cupsPackages = mkOption {
+        # cups is a dependency of quite a lot of packages, same applies to ghostscript
+        # So it might be a good idea to allow overriding anything easily
+        default =
+          let cups = pkgs.cups.override { version = "1.7.x"; }; in
+
+          # include this cups
+          { inherit cups; }
+
+          # and important packages and force version of cups, ghostscript in
+          # the dependency chain
+          // (mapAttrs (name: value: value.deepOverride {
+               inherit cups;
+               ghostscript = pkgs.ghostscriptMainline_9_10;
+             }) { inherit (pkgs) cupsFilters cups_pdf_filter samba splix ghostscript gutenprint gutenprintCVS; });
+
+        description = ''
+          A attrset containing all cups related derivations to be used to build
+          up this service.
+        '';
+      };
+
+      drivers = mkOption {
+        example = [ config.services.printing.cupsPackages.splix ];
+        description = ''
+          CUPS drivers (CUPS, gs and samba are added unconditionally).
+          gutenprint see <option>gutenprintPackage</option>
+        '';
+      };
+
+      tempDir = mkOption {
+        default = "/tmp";
+        example = "/tmp/cups";
+        description = ''
+          CUPSd temporary directory.
+        '';
+      };
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.services.printing.enable {
+
+    users.extraUsers = singleton
+      { name = "cups";
+        uid = config.ids.uids.cups;
+        group = "lp";
+        description = "CUPS printing services";
+      };
+
+    environment.systemPackages = [ cupsPackages.cups ] ++ gutenprintPackageList;
+
+    services.dbus.packages = [ cupsPackages.cups ];
+
+    # Cups uses libusb to talk to printers, and does not use the
+    # linux kernel driver. If the driver is not in a black list, it
+    # gets loaded, and then cups cannot access the printers.
+    boot.blacklistedKernelModules = [ "usblp" ];
+
+    systemd.services.cupsd =
+      { description = "CUPS Printing Daemon";
+
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network-interfaces.target" ];
+
+        path = [ cupsPackages.cups ];
+
+        preStart =
+          ''
+            mkdir -m 0755 -p /etc/cups
+            mkdir -m 0700 -p /var/cache/cups
+            mkdir -m 0700 -p /var/spool/cups
+            mkdir -m 0755 -p ${cfg.tempDir}
+          '';
+
+        # serviceConfig.Type = "forking";
+        serviceConfig.ExecStart = 
+          let cupsdConf = pkgs.writeText "cupsd.conf" cfg.cupsdConf;
+              cupsFilesConf = pkgs.writeText "cups-files.conf" cfg.cupsFilesConf;
+          in "@${cupsPackages.cups}/sbin/cupsd cupsd -f -c ${cupsdConf} -s ${cupsFilesConf}";
+      };
+
+    services.printing.drivers =
+      [ cupsPackages.cups
+        cupsPackages.cupsFilters
+        # cupsPackages.cups_pdf_filter # does not compile ..
+        cupsPackages.ghostscript additionalBackends pkgs.perl pkgs.coreutils pkgs.gnused
+      ] ++ gutenprintPackageList;
+
+    services.printing.cupsFilesConf =
+      ''
+        SystemGroup root
+
+        # Note: we can't use ${cupsPackages.cups}/etc/cups as the ServerRoot, since
+        # CUPS will write in the ServerRoot when e.g. adding new printers
+        # through the web interface.
+        ServerRoot /etc/cups
+
+        ServerBin ${bindir}/lib/cups
+        DataDir ${bindir}/share/cups
+
+        AccessLog syslog
+        ErrorLog syslog
+        PageLog syslog
+
+        TempDir ${cfg.tempDir}
+
+        # User and group used to run external programs, including
+        # those that actually send the job to the printer.  Note that
+        # Udev sets the group of printer devices to `lp', so we want
+        # these programs to run as `lp' as well.
+        User cups
+        Group lp
+      '';
+
+    # Set LogLevel to debug2 to get most useful information
+    services.printing.cupsdConf =
+      ''
+        # See AccessLog in cups-files.conf
+        LogLevel debug3
+
+        Listen localhost:631
+        Listen /var/run/cups/cups.sock
+
+        SetEnv PATH ${bindir}/lib/cups/filter:${bindir}/bin:${bindir}/sbin
+
+        AccessLogLevel all
+
+
+        Browsing On
+        BrowseOrder allow,deny
+        BrowseAllow @LOCAL
+
+        DefaultAuthType Basic
+
+        <Location />
+          Order allow,deny
+          Allow localhost
+        </Location>
+
+        <Location /admin>
+          Order allow,deny
+          Allow localhost
+        </Location>
+
+        <Location /admin/conf>
+          AuthType Basic
+          Require user @SYSTEM
+          Order allow,deny
+          Allow localhost
+        </Location>
+
+        <Policy default>
+          <Limit Send-Document Send-URI Hold-Job Release-Job Restart-Job Purge-Jobs Set-Job-Attributes Create-Job-Subscription Renew-Subscription Cancel-Subscription Get-Notifications Reprocess-Job Cancel-Current-Job Suspend-Current-Job Resume-Job CUPS-Move-Job>
+            Require user @OWNER @SYSTEM
+            Order deny,allow
+          </Limit>
+
+          <Limit Pause-Printer Resume-Printer Set-Printer-Attributes Enable-Printer Disable-Printer Pause-Printer-After-Current-Job Hold-New-Jobs Release-Held-New-Jobs Deactivate-Printer Activate-Printer Restart-Printer Shutdown-Printer Startup-Printer Promote-Job Schedule-Job-After CUPS-Add-Printer CUPS-Delete-Printer CUPS-Add-Class CUPS-Delete-Class CUPS-Accept-Jobs CUPS-Reject-Jobs CUPS-Set-Default>
+            AuthType Basic
+            Require user @SYSTEM
+            Order deny,allow
+          </Limit>
+
+          <Limit Cancel-Job CUPS-Authenticate-Job>
+            Require user @OWNER @SYSTEM
+            Order deny,allow
+          </Limit>
+
+          <Limit All>
+            Order deny,allow
+          </Limit>
+        </Policy>
+      '';
+
+    # Allow CUPS to receive IPP printer announcements via UDP.
+    networking.firewall.allowedUDPPorts = [ 631 ];
+
+  };
+}
diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 1be3587c3bb9..cd72a12c965c 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -4,27 +4,27 @@ with pkgs.lib;
 
 let
 
-  inherit (pkgs) cups;
-
   cfg = config.services.printing;
 
+  inherit (cfg) cupsPackages;
+
   additionalBackends = pkgs.runCommand "additional-cups-backends" { }
     ''
       mkdir -p $out
-      if [ ! -e ${pkgs.cups}/lib/cups/backend/smb ]; then
+      if [ ! -e ${cupsPackages.cups}/lib/cups/backend/smb ]; then
         mkdir -p $out/lib/cups/backend
-        ln -sv ${pkgs.samba}/bin/smbspool $out/lib/cups/backend/smb
+        ln -sv ${cupsPackages.samba}/bin/smbspool $out/lib/cups/backend/smb
       fi
 
       # Provide support for printing via HTTPS.
-      if [ ! -e ${pkgs.cups}/lib/cups/backend/https ]; then
+      if [ ! -e ${cupsPackages.cups}/lib/cups/backend/https ]; then
         mkdir -p $out/lib/cups/backend
-        ln -sv ${pkgs.cups}/lib/cups/backend/ipp $out/lib/cups/backend/https
+        ln -sv ${cupsPackages.cups}/lib/cups/backend/ipp $out/lib/cups/backend/https
       fi
 
       # Import filter configuration from Ghostscript.
       mkdir -p $out/share/cups/mime/
-      ln -v -s "${pkgs.ghostscript}/etc/cups/"* $out/share/cups/mime/
+      ln -v -s "${cupsPackages.ghostscript}/etc/cups/"* $out/share/cups/mime/
     '';
 
   # Here we can enable additional backends, filters, etc. that are not
@@ -80,6 +80,29 @@ in
         '';
       };
 
+      cupsPackages = mkOption {
+        # cups is a dependency of quite a lot of packages, same applies to ghostscript
+        # So it might be a good idea to allow overriding anything easily
+        default =
+          let cups = pkgs.cups.override { version = "1.5.4"; }; in
+
+          # include this cups
+          { inherit cups; }
+
+          # and important packages and force version of cups, ghostscript in
+          # the dependency chain
+          // (mapAttrs (name: value: value.deepOverride {
+               inherit cups;
+               # newer version do no longer contain some files
+               ghostscript = pkgs.ghostscriptMainline_9_06;
+             }) { inherit (pkgs) cups_pdf_filter samba splix ghostscript gutenprint gutenprintCVS; });
+
+        description = ''
+          A attrset containing all cups related derivations to be used to build
+          up this service.
+        '';
+      };
+
       drivers = mkOption {
         type = types.listOf types.path;
         example = literalExample "[ pkgs.splix ]";
@@ -113,9 +136,9 @@ in
         description = "CUPS printing services";
       };
 
-    environment.systemPackages = [ cups ];
+    environment.systemPackages = [ cupsPackages.cups ];
 
-    services.dbus.packages = [ cups ];
+    services.dbus.packages = [ cupsPackages.cups ];
 
     # Cups uses libusb to talk to printers, and does not use the
     # linux kernel driver. If the driver is not in a black list, it
@@ -128,7 +151,7 @@ in
         wantedBy = [ "multi-user.target" ];
         after = [ "network-interfaces.target" ];
 
-        path = [ cups ];
+        path = [ cupsPackages.cups ];
 
         preStart =
           ''
@@ -139,12 +162,13 @@ in
           '';
 
         serviceConfig.Type = "forking";
-        serviceConfig.ExecStart = "@${cups}/sbin/cupsd cupsd -c ${pkgs.writeText "cupsd.conf" cfg.cupsdConf}";
+        serviceConfig.ExecStart = "@${cupsPackages.cups}/sbin/cupsd cupsd -c ${pkgs.writeText "cupsd.conf" cfg.cupsdConf}";
       };
 
     services.printing.drivers =
-      [ pkgs.cups pkgs.cups_pdf_filter pkgs.ghostscript additionalBackends pkgs.perl pkgs.coreutils pkgs.gnused ];
+      [ cupsPackages.cups cupsPackages.cups_pdf_filter cupsPackages.ghostscript additionalBackends pkgs.perl pkgs.coreutils pkgs.gnused ];
 
+    # Set LogLevel to debug2 to get most useful information
     services.printing.cupsdConf =
       ''
         LogLevel info
@@ -154,7 +178,7 @@ in
         Listen localhost:631
         Listen /var/run/cups/cups.sock
 
-        # Note: we can't use ${cups}/etc/cups as the ServerRoot, since
+        # Note: we can't use ${cupsPackages.cups}/etc/cups as the ServerRoot, since
         # CUPS will write in the ServerRoot when e.g. adding new printers
         # through the web interface.
         ServerRoot /etc/cups
diff --git a/pkgs/development/libraries/ijs/default.nix b/pkgs/development/libraries/ijs/default.nix
new file mode 100644
index 000000000000..d8bf27748ee0
--- /dev/null
+++ b/pkgs/development/libraries/ijs/default.nix
@@ -0,0 +1,26 @@
+{stdenv, fetchurl, ghostscript}:
+
+stdenv.mkDerivation {
+  name = "ijs-0.36";
+
+  enableParallelBuilding = true;
+
+  src = fetchurl {
+    url = http://www.openprinting.org/download/ijs/download/ijs-0.35.tar.bz2;
+    sha256 = "1ffaa1dnr99h2fjhn2pn5ckn9fs7f56xc92szzrq1i488h4gb98i";
+  };
+
+  buildInputs = [
+    # only required for building pdf documentation ?
+    # also requires db2ps ?
+    # ghostscript
+    ];
+
+  meta = {
+    description = "Library which implements a protocol for transmission of raster page images";
+    homepage = http://www.openprinting.org;
+    license = stdenv.lib.licenses.mit;
+    maintainers = [stdenv.lib.maintainers.marcweber];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/qpdf/default.nix b/pkgs/development/libraries/qpdf/default.nix
new file mode 100644
index 000000000000..ca26c0616689
--- /dev/null
+++ b/pkgs/development/libraries/qpdf/default.nix
@@ -0,0 +1,36 @@
+{stdenv, fetchurl
+  , zlib, libxslt, docbook_xml_dtd_45, docbook_xsl, libxml2, pcre
+
+, autoconf, automake, libtool
+}:
+
+stdenv.mkDerivation {
+  name = "qpdf-5.0.1";
+
+  enableParallelBuilding = true;
+
+  src = fetchurl {
+    url = http://sourceforge/qpdf/qpdf/5.0.1/qpdf-5.0.1.tar.gz;
+    sha256 = "1gggn5bqy61wvxw3b9dbjail7lvhzjjbiva1rh8viiba4w5qlrfh";
+  };
+
+  buildInputs = [zlib libxslt
+    docbook_xml_dtd_45 docbook_xsl
+    libxml2 pcre
+
+ autoconf automake libtool
+  ];
+
+  # makeFlags: rules.mk imports libtool.mk which sets SHELL to "" for whatever reason
+  preConfigure = ''
+    sed -i "s@/bin/bash@$(type -p bash)@" make/libtool.mk
+  '';
+
+  meta = {
+    description = "PDF is a C++ library and set of programs that inspect and manipulate the structure of PDF files. It can encrypt and linearize files, expose the internals of a PDF file, and do many other operations useful to end users and PDF developers.";
+    homepage = http://sourceforge.net/projects/qpdf/;
+    license = stdenv.lib.licenses.artistic2;
+    maintainers = [stdenv.lib.maintainers.marcweber];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index bb1f60ed5db0..ad67fc16b82d 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -1,42 +1,120 @@
 { stdenv, fetchurl, pkgconfig, zlib, libjpeg, libpng, libtiff, pam, openssl
-, dbus, libusb, acl }:
+, dbus, libusb, acl, versionedDerivation
+, ghostscript
+, version ? "1.5.4"
+}:
 
-let version = "1.5.4"; in
+versionedDerivation "cups" version {
 
-stdenv.mkDerivation {
-  name = "cups-${version}";
+  "1.5.4" = {
 
-  passthru = { inherit version; };
+    name = "cups-${version}";
+
+    src = fetchurl {
+      url = "http://www.cups.org/software/1.5.4/cups-1.5.4-source.tar.bz2";
+      md5 = "de3006e5cf1ee78a9c6145ce62c4e982"; # hash changed (2013-10)
+    };
+
+    configureFlags = "--localstatedir=/var --enable-dbus"; # --with-dbusdir
+
+    installFlags =
+      [ # Don't try to write in /var at build time.
+        "CACHEDIR=$(TMPDIR)/dummy"
+        "LOGDIR=$(TMPDIR)/dummy"
+        "REQUESTS=$(TMPDIR)/dummy"
+        "STATEDIR=$(TMPDIR)/dummy"
+        # Idem for /etc.
+        "PAMDIR=$(out)/etc/pam.d"
+        "DBUSDIR=$(out)/etc/dbus-1"
+        "INITDIR=$(out)/etc/rc.d"
+        "XINETD=$(out)/etc/xinetd.d"
+        # Idem for /usr.
+        "MENUDIR=$(out)/share/applications"
+        "ICONDIR=$(out)/share/icons"
+        # Work around a Makefile bug.
+        "CUPS_PRIMARY_SYSTEM_GROUP=root"
+      ];
+   };
+  "1.6.4" = {
+
+    name = "cups-${version}";
+
+    src = fetchurl {
+      url = http://www.cups.org/software/1.6.4/cups-1.6.4-source.tar.bz2;
+      sha256 = "0wvy3cxyk9a9bw5angcqr480fpa597l109yiai0za1id7gjc645r";
+    };
+
+    configureFlags = "--localstatedir=/var --enable-dbus"; # --with-dbusdir
+
+    installFlags =
+      [ # Don't try to write in /var at build time.
+        "CACHEDIR=$(TMPDIR)/dummy"
+        "LOGDIR=$(TMPDIR)/dummy"
+        "REQUESTS=$(TMPDIR)/dummy"
+        "STATEDIR=$(TMPDIR)/dummy"
+        # Idem for /etc.
+        "PAMDIR=$(out)/etc/pam.d"
+        "DBUSDIR=$(out)/etc/dbus-1"
+        "INITDIR=$(out)/etc/rc.d"
+        "XINETD=$(out)/etc/xinetd.d"
+        # Idem for /usr.
+        "MENUDIR=$(out)/share/applications"
+        "ICONDIR=$(out)/share/icons"
+        # Work around a Makefile bug.
+        "CUPS_PRIMARY_SYSTEM_GROUP=root"
+      ];
 
-  src = fetchurl {
-    url = "http://ftp.easysw.com/pub/cups/${version}/cups-${version}-source.tar.bz2";
-    md5 = "de3006e5cf1ee78a9c6145ce62c4e982";
   };
 
+  "1.7.x" = {
+    # new --with-rundir option, use it?
+
+    name = "cups-${version}";
+
+    src = fetchurl {
+      url = http://www.cups.org/software/1.7.0/cups-1.7.0-source.tar.bz2;
+      md5 = "5ab496a2ce27017fcdb3d7ec4818a75a";
+    };
+
+    configureFlags = "--localstatedir=/var --enable-dbus"; # --with-dbusdir
+
+    # preBuild = ''
+    # sed -i 's@/usr/bin/gs@gs@' config.h.in config.h */config.h
+    # '';
+
+    installFlags =
+      [ # Don't try to write in /var at build time.
+        "CACHEDIR=$(TMPDIR)/dummy"
+        "LOGDIR=$(TMPDIR)/dummy"
+        "REQUESTS=$(TMPDIR)/dummy"
+        "STATEDIR=$(TMPDIR)/dummy"
+        # Idem for /etc.
+        "PAMDIR=$(out)/etc/pam.d"
+        "DBUSDIR=$(out)/etc/dbus-1"
+        "INITDIR=$(out)/etc/rc.d"
+        "XINETD=$(out)/etc/xinetd.d"
+        # Idem for /usr.
+        "MENUDIR=$(out)/share/applications"
+        "ICONDIR=$(out)/share/icons"
+        # Work around a Makefile bug.
+        "CUPS_PRIMARY_SYSTEM_GROUP=root"
+      ];
+
+  };
+} {
+  # explicitly link against libgcc_s, to work around the infamous
+  # "libgcc_s.so.1 must be installed for pthread_cancel to work".
+  LDFLAGS = "-lgcc_s";
+
+  enableParallelBuilding = true;
+
+  passthru = { inherit version; };
+
   buildInputs = [ pkgconfig zlib libjpeg libpng libtiff libusb ]
     ++ stdenv.lib.optionals stdenv.isLinux [ pam dbus.libs acl ] ;
 
   propagatedBuildInputs = [ openssl ];
 
-  configureFlags = "--localstatedir=/var --enable-dbus"; # --with-dbusdir
-
-  installFlags =
-    [ # Don't try to write in /var at build time.
-      "CACHEDIR=$(TMPDIR)/dummy"
-      "LOGDIR=$(TMPDIR)/dummy"
-      "REQUESTS=$(TMPDIR)/dummy"
-      "STATEDIR=$(TMPDIR)/dummy"
-      # Idem for /etc.
-      "PAMDIR=$(out)/etc/pam.d"
-      "DBUSDIR=$(out)/etc/dbus-1"
-      "INITDIR=$(out)/etc/rc.d"
-      "XINETD=$(out)/etc/xinetd.d"
-      # Idem for /usr.
-      "MENUDIR=$(out)/share/applications"
-      "ICONDIR=$(out)/share/icons"
-      # Work around a Makefile bug.
-      "CUPS_PRIMARY_SYSTEM_GROUP=root"
-    ];
 
   meta = {
     homepage = "http://www.cups.org/";
diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
new file mode 100644
index 000000000000..cf372f598c7e
--- /dev/null
+++ b/pkgs/misc/cups/filters.nix
@@ -0,0 +1,66 @@
+{ stdenv, fetchurl, pkgconfig, cups
+
+, automake
+, autoconf
+, libtool
+, which
+, ijs
+, qpdf
+
+# deps from gentoo, which of those are required for building?
+, ghostscript # ghostscript version can be overridden in the cups module easily
+, poppler, fontconfig, freetype, lcms2, zlib, bc
+, libpng, libjpeg, libtiff, avahi
+}:
+
+stdenv.mkDerivation {
+  name = "cups-filter-1.0-for-cups-${cups.version}";
+
+  src = fetchurl {
+    url = http://www.openprinting.org/download/cups-filters/cups-filters-1.0-current.tar.gz;
+    sha256 = "0qy7lqdrjjwi4g1fkr97hp46lin5qc5fb7ng36pl5yxhmf4ghyba";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ 
+    pkgconfig cups poppler
+
+    ghostscript poppler fontconfig freetype lcms2 zlib bc
+    libpng libjpeg libtiff avahi ijs qpdf
+
+
+    automake libtool autoconf which
+  ];
+
+  configureFlags = [
+    "--with-gs-path=${ghostscript}/bin/gs"
+    "--with-pdftops-path=${ghostscript}/bin/pdftops"
+  ];
+
+  # without autogen.sh config.sub
+  preConfigure = ''
+    sh autogen.sh
+    makeFlags="$makeFlags INITDDIR=$out/etc/rc.d/init.d"
+    makeFlags="$makeFlags INITDIR=$out/etc/rc.d"
+    makeFlags="$makeFlags CUPS_SERVERBIN=$out/lib/cups"
+    makeFlags="$makeFlags CUPS_DATADIR=$out/share/cups"
+    makeFlags="$makeFlags CUPS_SERVERROOT=$out/etc/cups"
+    # makeFlags="$makeFlags CUPS_FONTPATH=$out/share/cups/fonts"
+
+    sed -i \
+      -e 's@#define BINDIR "/usr/bin"@#define BINDIR "/"@' \
+      -e 's@#define GS "gs"@#define GS "${ghostscript}/bin/gs"@' \
+      filter/gstoraster.c
+  '';
+  # NIX_CFLAGS_COMPILE=''-DBIN_DIR=\"/\" -DGS=\".${ghostscript}/bin/gs\"'';
+
+
+  meta = {
+    homepage = "http://www.linuxfoundation.org/collaborate/workgroups/openprinting/pdfasstandardprintjobformat";
+    description = "Cups PDF filters";
+    license = "GPLv2";
+    maintainers = [ stdenv.lib.maintainers.urkud ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index 142c75aeb0fa..53abd159dc1d 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -3,7 +3,9 @@
 , libiconvOrEmpty
 , x11Support ? false, x11 ? null
 , cupsSupport ? false, cups ? null
-, gnuFork ? true
+
+, versionedDerivation
+, version ? "9.06"
 }:
 
 assert x11Support -> x11 != null;
@@ -29,28 +31,68 @@ let
     maintainers = [ stdenv.lib.maintainers.viric ];
   };
 
-  gnuForkSrc = rec {
+in
+
+versionedDerivation "ghostscript" version {
+  "gnu-fork-9.04.x" = rec {
+    # !? fails to build, did I make a mistake?
+
     name = "ghostscript-9.04.1";
     src = fetchurl {
       url = "mirror://gnu/ghostscript/gnu-${name}.tar.bz2";
       sha256 = "0zqa6ggbkdqiszsywgrra4ij0sddlmrfa50bx2mh568qid4ga0a2";
     };
 
-    meta = meta_common;
+    configureFlags =
+      [ (if cupsSupport then "--enable-cups --with-install-cups" else "--disable-cups")
+      ];
+
     patches = [ ./purity.patch ];
+    meta = meta_common;
   };
 
-  mainlineSrc = rec {
+  "9.06" = rec {
+    # This still contains raster for cups  (eg gstopxl, gstoraster)
     name = "ghostscript-9.06";
+
     src = fetchurl {
       url = "http://downloads.ghostscript.com/public/${name}.tar.bz2";
       sha256 = "014f10rxn4ihvcr1frby4szd1jvkrwvmdhnbivpp55c9fssx3b05";
     };
+    configureFlags =
+      [ (if cupsSupport then "--enable-cups --with-install-cups" else "--disable-cups")
+      ];
+
+    preConfigure = ''
+      rm -R libpng jpeg lcms{,2} tiff freetype jbig2dec expat openjpeg
+
+      substituteInPlace base/unix-aux.mak --replace "INCLUDE=/usr/include" "INCLUDE=/no-such-path"
+      sed "s@if ( test -f \$(INCLUDE)[^ ]* )@if ( true )@" -i base/unix-aux.mak
+    '';
+
     meta = meta_common // {
       homepage = "http://www.ghostscript.com/";
       description = "GPL Ghostscript, a PostScript interpreter";
     };
 
+  };
+
+  "9.10" = rec {
+    # This no longer contains raster for cups, should be contained in cups-filters now?
+
+    name = "ghostscript-9.10";
+    src = fetchurl {
+      url = "http://downloads.ghostscript.com/public/${name}.tar.bz2";
+      sha256 = "106mglk77dhdra1m0ddnmaq645xj1aj45qvlh8izv3xx4cdrv3bc";
+    };
+
+
+    # enableParallelBuilding = true; # set to false?
+
+    configureFlags =
+      [ (if cupsSupport then "--enable-cups" else "--disable-cups")
+      ];
+
     preConfigure = ''
       rm -R libpng jpeg lcms{,2} tiff freetype jbig2dec expat openjpeg
 
@@ -58,14 +100,13 @@ let
       sed "s@if ( test -f \$(INCLUDE)[^ ]* )@if ( true )@" -i base/unix-aux.mak
     '';
     patches = [];
-  };
-
-  variant = if gnuFork then gnuForkSrc else mainlineSrc;
-
-in
 
-stdenv.mkDerivation rec {
-  inherit (variant) name src meta;
+    meta = meta_common // {
+      homepage = "http://www.ghostscript.com/";
+      description = "GPL Ghostscript, a PostScript interpreter";
+    };
+  };
+} {
 
   fonts = [
     (fetchurl {
@@ -95,7 +136,12 @@ stdenv.mkDerivation rec {
   NIX_LDFLAGS =
     "-lz -rpath${ if stdenv.isDarwin then " " else "="}${freetype}/lib";
 
-  patches = variant.patches ++ [ ./urw-font-files.patch ];
+  patches = [ ./urw-font-files.patch ];
+
+  configureFlags =
+    [ "--with-system-libtiff"
+      (if x11Support then "--with-x" else "--without-x")
+    ];
 
   preConfigure = ''
     # "ijs" is impure: it contains symlinks to /usr/share/automake etc.!
@@ -103,13 +149,7 @@ stdenv.mkDerivation rec {
 
     # Don't install stuff in the Cups store path.
     makeFlagsArray=(CUPSSERVERBIN=$out/lib/cups CUPSSERVERROOT=$out/etc/cups CUPSDATA=$out/share/cups)
-  '' + stdenv.lib.optionalString (variant ? preConfigure) variant.preConfigure;
-
-  configureFlags =
-    [ "--with-system-libtiff"
-      (if x11Support then "--with-x" else "--without-x")
-      (if cupsSupport then "--enable-cups --with-install-cups" else "--disable-cups")
-    ];
+  '';
 
   doCheck = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76b52f899d55..49e6cacd04be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4298,6 +4298,8 @@ let
     inherit (gnome) gtkdoc;
   };
 
+  qpdf = callPackage ../development/libraries/qpdf { };
+
   qt_gstreamer = callPackage ../development/libraries/gstreamer/legacy/qt-gstreamer {};
 
   gnet = callPackage ../development/libraries/gnet { };
@@ -4449,6 +4451,8 @@ let
 
   id3lib = callPackage ../development/libraries/id3lib { };
 
+  ijs = callPackage ../development/libraries/ijs { };
+
   iksemel = callPackage ../development/libraries/iksemel { };
 
   ilbc = callPackage ../development/libraries/ilbc { };
@@ -10012,12 +10016,28 @@ let
 
   beep = callPackage ../misc/beep { };
 
+  # This is for testing builds only. See cupsPackages in modules/cupsd*.nix files
   cups = callPackage ../misc/cups { libusb = libusb1; };
+  cupsPackages = thisCups: {
+    cups = thisCups;
+    cupsFilters = cupsFilters.override { cups = thisCups; };
+    gutenprint = gutenprint.override { cups = thisCups; };
+    gutenprintCVS = gutenprint.override { cups = thisCups; version = "cvs"; };
+    ghostscript = ghostscriptMainline_9_10;
+  };
+  cups16 = cupsPackages (cups.override { version = "1.6.4"; });
+  cups17 = cupsPackages (cups.override { version = "1.7.x"; });
 
+  # cups 1.5.4
   cups_pdf_filter = callPackage ../misc/cups/pdf-filter.nix { };
 
+  # cups 1.6.4+
+  cupsFilters = callPackage ../misc/cups/filters.nix { };
+
   gutenprint = callPackage ../misc/drivers/gutenprint { };
 
+  # Now that even CVS gutenprint can be built I don't think we still need
+  # binaries .. (TODO remove it)
   gutenprintBin = callPackage ../misc/drivers/gutenprint/bin.nix { };
 
   cupsBjnp = callPackage ../misc/cups/drivers/cups-bjnp { };
@@ -10061,7 +10081,13 @@ let
   ghostscript = callPackage ../misc/ghostscript {
     x11Support = false;
     cupsSupport = config.ghostscript.cups or true;
-    gnuFork = config.ghostscript.gnu or false;
+    version = if config.ghostscript.gnu or false then "gnu-fork-9.04.x" else "9.06";
+  };
+
+  ghostscriptMainline_9_06 = ghostscript.override { version = "9.06"; };
+  ghostscriptMainline_9_10 = ghostscript.override { version = "9.10"; };
+  ghostscriptGnu = ghostscript.override {
+    version = "gnu-fork-9.04.x";
   };
 
   ghostscriptX = appendToName "with-X" (ghostscript.override {
