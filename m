From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hylafaxp: init at 5.5.8
Date: Sun, 09 Oct 2016 14:34:17 +0000
Message-ID: <19392.patch.31a5b0d2e3dd@nixpkgs.nixlore.dev>
In-Reply-To: <19392@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392/commits/31a5b0d2e3dda563c00d9db45e21bf7af238ae06
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   2 +-
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/hylafaxp.nix  | 274 ++++++++++++++++
 pkgs/servers/hylafaxp/default.nix             | 306 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 +
 5 files changed, 587 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/networking/hylafaxp.nix
 create mode 100644 pkgs/servers/hylafaxp/default.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 2881d843760d..55e487f62d80 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -45,7 +45,7 @@
       tomcat = 16;
       #audio = 17; # unused
       #floppy = 18; # unused
-      #uucp = 19; # unused
+      uucp = 19;
       #lp = 20; # unused
       #proc = 21; # unused
       pulseaudio = 22; # must match `pulseaudio' GID
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 26e5d625848d..c667984aef23 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -361,6 +361,7 @@
   ./services/networking/heyefi.nix
   ./services/networking/hostapd.nix
   ./services/networking/htpdate.nix
+  ./services/networking/hylafaxp.nix
   ./services/networking/i2pd.nix
   ./services/networking/i2p.nix
   ./services/networking/iodine.nix
diff --git a/nixos/modules/services/networking/hylafaxp.nix b/nixos/modules/services/networking/hylafaxp.nix
new file mode 100644
index 000000000000..76830e622030
--- /dev/null
+++ b/nixos/modules/services/networking/hylafaxp.nix
@@ -0,0 +1,274 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  setupScript = ''
+    ## locks
+    mkdir -p -m 0755 /var/lock/uucp
+    chown "uucp:uucp" "/var/lock/uucp"
+    ## etc
+    cp -r ${pkgs.hylafaxp}/share/hylafax/etc/hylafax /etc
+    cat ${_pagesizes} - > /etc/hylafax/pagesizes
+    chown -R "uucp:uucp" "/etc/hylafax"
+    chmod -R 0755 /etc/hylafax
+    ## spool
+    cp -r ${pkgs.hylafaxp}/share/hylafax/var/spool/hylafax /var/spool
+    ${if (config.services.hylafaxp.config != "") then "cat ${_config} - > /var/spool/hylafax/etc/config" else ""}
+    ${if (config.services.hylafaxp.hfaxd.hosts != "") then "cat ${_hosts_hfaxd} - > /var/spool/hylafax/etc/hosts.hfaxd" else ""}
+    ${if (config.services.hylafaxp.faxDispatch != "") then "cat ${_FaxDispatch} - > /var/spool/hylafax/etc/FaxDispatch" else ""}
+    ${pkgs.ghostscript}/bin/gs -q -sDEVICE=tiffg3 -sFONTPATH="${_fontPath}" /var/spool/hylafax/bin/genfontmap.ps > /var/spool/hylafax/etc/Fontmap.HylaFAX 2>/dev/null
+    ${if (config.services.hylafaxp.devs!={ "" = ""; }) then (concatStringsSep ";" (zipListsWith (a: b: "cp " + a + " /var/spool/hylafax/etc/config." + b) _configDevs _devs)) else ""}
+    chmod 0755 /var/spool/hylafax
+    ls -A /var/spool/hylafax/ | grep -v -E 'recvq|log' | ${pkgs.gawk}/bin/awk '{print "/var/spool/hylafax/"$1}' | xargs chmod -R 0755
+    chmod 0755 /var/spool/hylafax/{recvq,log} # avoid overriding RecvFileMode and LogFileMode in /var/spool/hylafax/etc/config. See: hylafax-config(4)
+    ##
+    ## faxsetup mkfifos but it seems the services do it fine on their own.
+    ## kept commented out for reference or any future complications.
+    #rm -f ${pkgs.hylafaxp}/var/spool/hylafax/FIFO* 2>/dev/null
+    #mkfifo -m 0777 ${pkgs.hylafaxp}/var/spool/hylafax/FIFO ${if config.services.hylafaxp.devs != { "" = ""; } then ("${pkgs.hylafaxp}/var/spool/hylafax/FIFO." + (concatStringsSep " ${pkgs.hylafaxp}/var/spool/hylafax/FIFO." _devs)) else ""} 2>/dev/null
+    ##
+    ${if (config.services.hylafaxp.hfaxd.hosts != "") then "chmod 0600 /var/spool/hylafax/etc/hosts.hfaxd" else ""} #runtime enforced sercurity. see: hfaxd/User.c++:160
+    chown -R "uucp:uucp" "/var/spool/hylafax"
+  '';
+  _fontPath = concatStringsSep " " [
+    "${pkgs.ghostscript}/share/ghostscript/fonts"
+    "${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/lib"
+    "${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/Resource/Init"
+    "${pkgs.ghostscript}/share/ghostscript/${pkgs.ghostscript.version}/Resource/Font"
+    "${pkgs.ghostscript}/share/fonts/default/ghostscript"
+    "${pkgs.ghostscript}/share/fonts/default/Type1"
+    "${pkgs.ghostscript}/share/fonts/default/TrueType"
+  ];
+  _config = pkgs.writeText "config" config.services.hylafaxp.config;
+  _hosts_hfaxd = pkgs.writeText "hosts.hfaxd" config.services.hylafaxp.hfaxd.hosts;
+  _FaxDispatch = pkgs.writeText "FaxDispatch" config.services.hylafaxp.faxDispatch;
+  _pagesizes = pkgs.writeText "pagesizes" config.services.hylafaxp.pagesizes;
+  ## list of devs
+  _devs = mapAttrsToList (n: v: n) config.services.hylafaxp.devs;
+  ## list of per-dev config files
+  _configDevs = mapAttrsToList (n: v: pkgs.writeText n v) config.services.hylafaxp.devs;
+
+in
+{
+
+  ###### interface
+
+  options = {
+
+    services.hylafaxp.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to enable HylaFAX+, a Fax Management System.
+      '';
+    };
+
+    services.hylafaxp.devs = mkOption {
+      default = { "" = ""; };
+      example = { ttyACM0 = "/var/spool/hylafax/etc/config.ttyACM0 content"; ttyS1 = "/var/spool/hylafax/etc/config.ttyS1 content"; };
+      type = types.attrsOf types.lines;
+      description = ''
+        The ttyFOOBAR devices and their /var/spool/hylafax/etc/config.ttyFOOBAR files.
+        Run faxsetup to generate the files interactively.
+        Be sure to copy the results to configuration.nix!
+      '';
+    };
+
+    services.hylafaxp.config = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        The content of the /var/spool/hylafax/etc/config file.
+        Run faxsetup to generate one interactively.
+        Be sure to copy the results to configuration.nix!
+      '';
+    };
+
+    services.hylafaxp.pagesizes = mkOption {
+      type = types.lines;
+      default = ''
+        #	$Id: pagesizes.in 2 2005-11-11 21:32:03Z faxguy $
+        #
+        # Warning, /etc/hylafax/pagesizes was automatically created by NixOS.
+        #
+        # HylaFAX Page Size Database
+        #
+        # This file defines the set of known page sizes.  Note that the name is
+        # matched using a caseless comparison.  Most of the guaranteed reproducible
+        # areas are guesses based on scaling known GRA's.
+        #
+        # File format:
+        #
+        # 1. Comments are introduced by '#' and continue to the end of line.
+        # 2. The first two fields are the full and abbreviated page size names
+        #    and must be separated from the subsequent fields by a tab (possibly
+        #    followed by more whitespace).  Otherwise fields can be separated
+        #    by any amount of any kind of whitespace.
+        # 3. Numbers are all base 10 and in basic measurement units (BMU);
+        #    defined as 1/1200 x 25.4 mm for paper output with a scale factor
+        #    of one.
+        # 4. All fields must be present on a single line; otherwise the entry
+        #    is ignored.
+        # 5. Most all users of this database require a "default" entry that
+        #    specifies the default page size to use.  This entry should be placed
+        #    last so that inverse matches find the real page size name and not
+        #    the default entry.
+        #						Guaranteed Reproducible Area
+        # Name			Abbrev	Width	Height	Width	Height	Top	Left
+        ISO A3			A3	14030	19840	13200	 18480	472	345
+        ISO A4			A4	 9920	14030	 9240	 13200	472	345
+        ISO A5			A5	 7133	 9921	 6455	  9236	472	345
+        ISO A6			A6	 5055	 6991	 4575	  6508	472	345
+        ISO B4			B4	12048	17196	11325	 16010	472	345
+        North American Letter	NA-LET	10200	13200	 9240	 12400	472	345
+        American Legal		US-LEG	10200	16800	 9240	 15775	472	345
+        American Ledger		US-LED	13200	20400	11946	 19162	472	345
+        American Executive	US-EXE	 8700	12600	 7874	 11835	472	345
+        Japanese Letter		JP-LET	 8598	12141	 7600	 10200	900	400
+        Japanese Legal		JP-LEG	12141	17196	11200	 15300	900	400
+        #
+        default			A4	 9920	14030	 9240	 13200	472	345
+      '';
+      description = ''
+        Page sizes as defined in /etc/hylafax/pagesizes.
+        Defaults to A4.
+      '';
+    };
+
+    services.hylafaxp.faxDispatch = mkOption {
+      type = types.lines;
+      default = "";
+      example = ''
+        SENDTO=FaxMaster;
+        FILETYPE=tif;
+      '';
+      description = ''
+        faxrcvd's facsimile dispatching script at /var/spool/hylafax/etc/FaxDispatch.
+      '';
+    };
+
+    services.hylafaxp.hfaxd = {
+      enable = mkOption {
+        type = types.bool;
+        default = false ;
+        description = ''
+          Whether to enable hfaxd, HylaFAX+ client-server protocol server.
+        '';
+      };
+      port = mkOption {
+        type = types.int;
+        default = 4559 ;
+        description = ''
+          hfaxd's port.
+        '';
+      };
+      hosts = mkOption {
+        type = types.lines;
+        default = ''
+          localhost
+          127.0.0.1
+        '';
+        description = ''
+          The client access control list at /var/spool/hylafax/etc/hosts.hfaxd.
+          Run faxadduser to add hosts, users and passwords.
+          Be sure to copy the results to configuration.nix!
+        '';
+      };
+    };
+
+  };
+
+  ###### implementation
+
+  config = mkIf config.services.hylafaxp.enable {
+    environment.systemPackages = with pkgs; [ hylafaxp ];
+
+    users.extraUsers = [
+      {
+        name = "uucp";
+        uid = config.ids.uids.uucp;
+        group = "uucp";
+      }
+    ];
+
+    # the services refork as uucp on their own
+    systemd = mkMerge [
+      ({
+        targets.hylafaxp = {
+          description = "HylaFAX+ Server";
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+        };
+      })
+      (mkIf (config.services.hylafaxp.devs!={ "" = ""; } && _devs!="") {
+        services = let
+          mkFaxgettyService = dev:
+          nameValuePair "hylafaxp-faxgetty-${dev}" {
+            description = "faxgetty ${dev}: HylaFAX+ front-door process";
+            after = [ "hylafaxp-setup.service" "hylafaxp-faxq.service" "${dev}.device" ];
+            before = optional config.services.hylafaxp.hfaxd.enable "hylafaxp-hfaxd.service";
+            wantedBy = [ "${dev}.device" ];
+            requiredBy = [ "hylafaxp.target" ];
+            partOf = [ "hylafaxp.target" ];
+            serviceConfig = {
+              ExecStart = "${pkgs.hylafaxp}/bin/faxgetty -D -q /var/spool/hylafax ${dev}";
+              ExecStop = "${pkgs.hylafaxp}/bin/faxquit -q /var/spool/hylafax ${dev}";
+              KillSignal = "SIGHUP"; # gives faxquit a chance
+              User = "root";
+              Group = "root";
+              Restart = "always";
+              RestartSec = 3; # hardware tty devices can be slow to respond
+              Type = "forking";
+            };
+          };
+        in listToAttrs (map mkFaxgettyService _devs) // { };
+      })
+      ({
+        services = {
+          "hylafaxp-faxq" = {
+            description = "faxq: HylaFAX+ queue manager process";
+            before = optional config.services.hylafaxp.hfaxd.enable "hylafaxp-hfaxd.service";
+            after = [ "hylafaxp-setup.service" ];
+            requiredBy = [ "hylafaxp.target" ];
+            partOf = [ "hylafaxp.target" ];
+            serviceConfig = {
+              ExecStart = "${pkgs.hylafaxp}/bin/faxq -q /var/spool/hylafax";
+              ExecStop = "${pkgs.hylafaxp}/bin/faxquit -q /var/spool/hylafax";
+              KillSignal = "SIGHUP"; # gives faxquit a chance
+              User = "root";
+              Group = "root";
+              Restart = "always";
+              RestartSec = 1;
+              Type = "forking";
+            };
+          };
+          "hylafaxp-hfaxd" = mkIf config.services.hylafaxp.hfaxd.enable {
+            description = "hfaxd: HylaFAX+ client-server protocol server";
+            after = [ "hylafaxp-setup.service" "hylafaxp-faxq.service" ];
+            requiredBy = [ "hylafaxp.target" ];
+            partOf = [ "hylafaxp.target" ];
+            serviceConfig = {
+              ExecStart = "${pkgs.hylafaxp}/bin/hfaxd -i ${toString config.services.hylafaxp.hfaxd.port} -q /var/spool/hylafax";
+              User = "root";
+              Group = "root";
+              Restart = "always";
+              RestartSec = 1;
+              Type = "forking";
+            };
+          };
+          "hylafaxp-setup" = {
+            description = "HylaFAX+ Setup Task";
+            requiredBy = [ "hylafaxp.target" ];
+            partOf = [ "hylafaxp.target" ];
+            script = setupScript;
+            serviceConfig = {
+              Type = "oneshot";
+            };
+          };
+        };
+      })
+    ];
+  };
+}
diff --git a/pkgs/servers/hylafaxp/default.nix b/pkgs/servers/hylafaxp/default.nix
new file mode 100644
index 000000000000..fd8cb3286402
--- /dev/null
+++ b/pkgs/servers/hylafaxp/default.nix
@@ -0,0 +1,306 @@
+{ stdenv, automake, writeText, fetchurl, coreutils, utillinux, binutils
+, glibc, diffutils, file, psmisc, gnugrep, gnused, gawk, sharutils, zlib
+, ghostscript, libtiff, jbigkit, libjpeg, lcms2
+, pam, openldap
+}:
+
+let
+  __systemParts = stdenv.lib.splitString "-" stdenv.system;
+  _arch = stdenv.lib.elemAt __systemParts 0;
+  _os = stdenv.lib.elemAt __systemParts 1;
+  _fontPath = builtins.concatStringsSep ":" [
+    "${ghostscript}/share/ghostscript/fonts"
+    "${ghostscript}/share/ghostscript/${ghostscript.version}/lib"
+    "${ghostscript}/share/ghostscript/${ghostscript.version}/Resource/Init"
+    "${ghostscript}/share/ghostscript/${ghostscript.version}/Resource/Font"
+    "${ghostscript}/share/fonts/default/ghostscript"
+    "${ghostscript}/share/fonts/default/Type1"
+    "${ghostscript}/share/fonts/default/TrueType"
+  ];
+
+in stdenv.mkDerivation rec {
+  name = "hylafaxp-${version}";
+  version = "5.5.8";
+
+  src = fetchurl {
+    url = mirror://sourceforge/hylafax/hylafax-5.5.8.tar.gz;
+    sha256 = "0rnj3a89s2qcmkkgkr7ml7id6ah227rk0p8g59salrxyy0s4wsp0";
+  };
+
+  postPatch = ''
+    substituteInPlace faxcover/edit-faxcover.sh.in \
+      --replace "PATH=/bin" "PATH=${coreutils}/bin:/bin"
+    substituteInPlace etc/faxsetup.sh.in \
+      --replace "@FILECMD@" "${file}/bin/file" \
+      --replace "@FUSER@" "${psmisc}/bin/fuser" \
+      --replace "@UUENCODE@" "${sharutils}/bin/uuencode" \
+      --replace "PATH=/bin" "PATH=${coreutils}/bin:${gnused}/bin:${gnugrep}/bin:${gawk}/bin:/bin" \
+      --replace "/etc/postfix" "/var/postfix/conf" \
+      --replace "/usr/lib/aliases" "/etc/aliases"
+    substituteInPlace faxmail/mailfax.sh-postfix \
+      --replace "/etc/postfix" "/var/postfix/conf"
+    substituteInPlace util/faxadduser.c \
+      --replace "60002" "65534"
+    substituteInPlace hfaxd/manifest.h \
+      --replace "60002" "65534"
+    substituteInPlace configure \
+      --replace "60002" "65534" \
+      --replace "/usr/local/share/ghostscript/fonts" "${ghostscript}/share/ghostscript/fonts"
+  '';
+
+  hyla_conf = writeText "hyla.conf" ''
+    # Warning, FontMap/FontPath was automatically generated by NixOS
+    FontMap:   @out@/var/spool/hylafax/etc
+    FontPath:  ${_fontPath}
+  '';
+
+  setup_cache = writeText "setup.cache" ''
+    # Warning, setup.cache was automatically generated by NixOS
+    AWK='${gawk}/bin/awk'
+    BIN='@out@/bin'
+    CAT='${coreutils}/bin/cat'
+    CHGRP='${coreutils}/bin/chgrp'
+    CHMOD='${coreutils}/bin/chmod'
+    CHOWN='${coreutils}/bin/chown'
+    CP='${coreutils}/bin/cp'
+    DPSRIP='ps2fax.exe'
+    ECHO='${coreutils}/bin/echo'
+    ENCODING='base64'
+    FAXQ_SERVER='yes'
+    FILECMD='${file}/bin/file'
+    FONTPATH='${_fontPath}'
+    FUSER='${psmisc}/bin/fuser'
+    GREP='${gnugrep}/bin/grep'
+    GSRIP='${ghostscript}/bin/gs'
+    HFAXD_SERVER='yes'
+    HFAXD_SNPP_SERVER='no'
+    IMPRIP='psrip'
+    LIBDATA='@out@/etc/hylafax'
+    LIBEXEC='@out@/bin'
+    LN='${coreutils}/bin/ln'
+    MANDIR='@out@/share/man'
+    MIMENCODE='${coreutils}/bin/base64'
+    MKFIFO='${coreutils}/bin/mkfifo'
+    MV='${coreutils}/bin/mv'
+    PATHEGETTY='egetty'
+    PATHGETTY='${utillinux}/bin/agetty'
+    PATH='${coreutils}/bin:${gnused}/bin:${gnugrep}/bin:${gawk}/bin:/bin:/usr/bin:/etc'
+    PATHVGETTY='vgetty'
+    PCL6CMD='pcl6'
+    PSPACKAGE='gs'
+    RM='${coreutils}/bin/rm'
+    SBIN='@out@/bin'
+    SCRIPT_SH='/bin/sh'
+    SED='${gnused}/bin/sed'
+    SENDMAIL='/var/setuid-wrappers/sendmail'
+    SPOOL='@out@/var/spool/hylafax'
+    SYSVINIT='''
+    TARGET='${_arch}-unknown-${_os}-gnu'
+    TIFF2PDF='${libtiff}/bin/tiff2pdf'
+    TIFFBIN='${libtiff}/bin'
+    TTYCMD='${coreutils}/bin/tty'
+    UUCP_LOCKDIR='@out@/var/lock/uucp'
+    UUCP_LOCKTYPE='ascii'
+    UUENCODE='${sharutils}/bin/uuencode'
+  '';
+
+  setup_modem = writeText "setup.modem" ''
+    # Warning, setup.modem was automatically generated by NixOS
+    prompt()
+    {
+       ${coreutils}/bin/echo -n "$* "
+    }
+          ttyPort()
+          {
+        ${coreutils}/bin/expr $1 : 'tty\(.*\)'
+          }
+          ttyLocks()
+          {
+        ${coreutils}/bin/echo $UUCP_LOCKDIR/LCK..`${coreutils}/bin/expr /$1 : '.*/\(.*\)'`
+          }
+          ttyAliases()
+          {
+        if [ -z "`${coreutils}/bin/echo $1 | ${gnugrep}/bin/grep "^/"`" ]; then ${coreutils}/bin/printf "/dev/"; fi
+        ${coreutils}/bin/echo $1
+          }
+          ttyDev()
+          {
+        if [ -z "`${coreutils}/bin/echo $1 | ${gnugrep}/bin/grep "^/"`" ]; then ${coreutils}/bin/printf "/dev/"; fi
+        ${coreutils}/bin/echo $1
+          }
+          checkPort()
+          {
+         return
+          }
+          ttyStty()
+          {
+        ${coreutils}/bin/echo ${coreutils}/bin/stty
+          }
+          ttySpeeds()
+          {
+        speeds=
+        if [ -z "$SPEED" ]; then
+            for s in 38400 19200 9600 4800 2400 1200; do
+          onDev ${coreutils}/bin/stty $s </dev/null >/dev/null 2>&1 && speeds="$speeds $s"
+            done
+        fi
+        ${coreutils}/bin/echo $speeds
+          }
+  '';
+
+  config_site = writeText "config.site" ''
+    DSO="auto" #dynamic shared objects
+    GETTY="SysV" #witohut logwtmp
+    HTML="no" #docs
+    REGEX="no" #we use glibc's
+    UTMP="auto"
+    PS="gs" #no DPS\IMP in linux
+    gs="yes"
+    SGI2FAX="no" #SGI IRIX (gl/image.h)
+    DPS="no" #SGI IRIX
+    IMP="no" #SGI IRIX
+
+    DIR_BIN="@out@/bin"
+    DIR_SBIN="@out@/bin"
+    DIR_LIBEXEC="@out@/bin"
+    DIR_LIB="@out@/lib"
+    DIR_LIBDATA="@out@/etc/hylafax"
+    DIR_MAN="@out@/share/man"
+    DIR_SPOOL="@out@/var/spool/hylafax"
+    DIR_LOCKS="@out@/var/lock/uucp"
+    FONTMAP="${ghostscript}/share/ghostscript/${ghostscript.version}"
+    PATH_AFM="${ghostscript}/share/ghostscript/fonts"
+
+    #unused. html docs.
+    DIR_HTML="@out@/var/httpd/htdocs/hylafax"
+    DIR_CGI="@out@/var/httpd/cgi-bin"
+    HTMLPATH="/hylafax"
+    CGIPATH="/cgi-bin"
+
+    DEFVRES="196" #default fine quality
+    FILLORDER="MSB2LSB"
+    FAXGID="uucp"
+    FAXUID="uucp"
+    PAGESIZE="ISO A4"
+    SYSGID="root"
+    SYSUID="root"
+    LOCKS="ascii"
+
+    PATH_GETTY="${utillinux}/bin/agetty"
+    PATH_VGETTY="vgetty"
+    PATH_EGETTY="egetty"
+    PATH_SENDMAIL="/var/setuid-wrappers/sendmail"
+    PATH_GSRIP="${ghostscript}/bin/gs"
+    PATH_DPSRIP="ps2fax.exe" #unused IRIX's DPS
+    PATH_IMPRIP="psrip" #unused IRIX's IMP
+    MANSCHEME="sysv-source-cat-strip"
+
+    SYSVINIT="no" #we use systemd
+    #reference for non-nixos linux systems.
+    DIR_SYSVINIT="@out@/etc/rc.d/init.d" #unused
+    DIR_SYSVINITSTART="../rc2.d ../rc3.d ../rc4.d ../rc5.d" #unused
+    DIR_SYSVINITSTOP="../rc0.d ../rc1.d ../rc6.d" #unused
+    NAME_SYSVINITSTART="S97hylafax" #unused
+    NAME_SYSVINITSTOP="K05hylafax" #unused
+    FAXQ_SERVER="yes"
+    HFAXD_SERVER="yes"
+    HFAXD_SNPP_SERVER="no" #pagers
+
+    #svr4 pkginfo. unused?
+    PKG_ARCH=${_arch}
+    PKG_EMAIL=nix-dev@lists.science.uu.nl
+    PKG_VENDOR="NixOS"
+
+    AR="${binutils}/bin/ar"
+    STRIP="${binutils}/bin/strip"
+
+    LIBTIFF="-L${libtiff}/lib -ltiff"
+    TIFFINC="-I${libtiff.dev}/include"
+    TIFFBIN="${libtiff.bin}/bin"
+
+    LIBZ="-L${zlib.out}/lib -lz"
+    ZLIBINC="-I${zlib.dev}/include"
+
+    #glibc's regex
+    LIBREGEX=" "
+    REGEXINC="-I${glibc.dev}/include"
+
+    CONFIG_MAXGID="65534" #nobody on linux
+
+    AWK="${gawk}/bin/awk"
+    CAT="${coreutils}/bin/cat"
+    CHGRP="${coreutils}/bin/chgrp"
+    CHMOD="${coreutils}/bin/chmod"
+    CHOWN="${coreutils}/bin/chown"
+    CMP="${diffutils}/bin/cmp"
+    COL="${utillinux}/bin/col"
+    CP="${coreutils}/bin/cp"
+    ECHO="${coreutils}/bin/echo"
+    FILECMD="${file}/bin/file"
+    FUSER="${psmisc}/bin/fuser"
+    GREP="${gnugrep}/bin/grep"
+    LN="${coreutils}/bin/ln"
+    LN_S="-s"
+    MAN="man"
+    MIMENCODE="${coreutils}/bin/base64"
+    MKDIR="${coreutils}/bin/mkdir"
+    MKFIFO="${coreutils}/bin/mkfifo"
+    MV="${coreutils}/bin/mv"
+    MV_F="-f"
+    PWDCMD="${coreutils}/bin/pwd"
+    RMCMD="${coreutils}/bin/rm"
+    SED="${gnused}/bin/sed"
+    SCRIPT_SH="/bin/sh"
+    SORT="${coreutils}/bin/sort"
+
+    TIFF2PDF="${libtiff}/bin/tiff2pdf"
+    TTYCMD="${coreutils}/bin/tty"
+    UUENCODE="${sharutils}/bin/uuencode"
+    MIMENCODE="mimencode" #needs metamail
+    PCL6CMD="pcl6" #needs GhostPCL
+  '';
+
+  configurePhase = ''
+    cp ${config_site} config.site
+    substituteAllInPlace config.site
+    ./configure --nointeractive
+  '';
+
+  hardeningDisable = [ "format" ];
+
+  nativeBuildInputs = [ automake ];
+  buildInputs = [
+    ghostscript libtiff jbigkit libjpeg lcms2
+    pam openldap
+  ];
+
+  postInstall = ''
+    cp ${hyla_conf} $out/etc/hylafax/hyla.conf
+    cp ${setup_cache} $out/var/spool/hylafax/etc/setup.cache
+    cp ${setup_modem} $out/var/spool/hylafax/etc/setup.modem
+    substituteAllInPlace $out/etc/hylafax/hyla.conf
+    substituteAllInPlace $out/var/spool/hylafax/etc/setup.cache
+    substituteAllInPlace $out/var/spool/hylafax/etc/setup.modem
+    ln -s $out/var/spool/hylafax/bin/ps2fax.gs \
+      $out/var/spool/hylafax/bin/ps2fax
+    ln -s $out/var/spool/hylafax/bin/pdf2fax.gs \
+      $out/var/spool/hylafax/bin/pdf2fax
+    chmod +x $out/bin/* $out/var/spool/hylafax/bin/* \
+      $out/etc/hylafax/faxmail/*/*
+    #writeable spool
+    mkdir -p $out/share/hylafax
+    mv $out/var $out/share/hylafax
+    ln -s /var $out/var
+    #writeable etc
+    mv $out/etc $out/share/hylafax
+    ln -s /etc $out/etc
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Fax Management System";
+    homepage = http://hylafax.sourceforge.net;
+    license = licenses.bsd3;
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ ramkromberg ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b411cca4a6c..cc3c414613d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6081,6 +6081,11 @@ in
 
   hyenae = callPackage ../tools/networking/hyenae { };
 
+  hylafaxp = callPackage ../servers/hylafaxp {
+    pam = null;
+    openldap = null;
+  };
+
   icestorm = callPackage ../development/tools/icestorm { };
 
   icmake = callPackage ../development/tools/build-managers/icmake { };
