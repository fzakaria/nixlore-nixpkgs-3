From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: update to v3.14.10
Date: Sat, 17 Oct 2015 20:27:19 +0000
Message-ID: <4693.c148949197@nixpkgs.nixlore.dev>
In-Reply-To: <4693@nixpkgs.nixlore.dev>
References: <4693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4693#issuecomment-148949197
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geerds @nckx @ttuegel
I still cannot use my printer with nixos :(
Could you help me to solve the issue?

The `Laser Jet Pro 400 451dw` works fine with ubuntu and hplip. In nixos it should be the `hplipWithPlugin` package that provides all I need. The correct PPD-File is `hp-lj_300_400_color_m351_m451-ps.ppd` but I still get the error "Filter failed".
With a wrong PPD, e.g. `hp-laserjet_pro_mfp_m125r.ppd` I can print at least a test page in b/w, so the general communication works. Also it makes no difference if I use USB or the Network.

Running `hp-check -r -t` tells me:
```
hp-check[20309]: info: :
hp-check[20309]: info: :HP Linux Imaging and Printing System (ver. 3.15.9)
hp-check[20309]: info: :Dependency/Version Check Utility ver. 15.1
hp-check[20309]: info: :
hp-check[20309]: info: :Copyright (c) 2001-15 Hewlett-Packard Development Company, LP
hp-check[20309]: info: :This software comes with ABSOLUTELY NO WARRANTY.
hp-check[20309]: info: :This is free software, and you are welcome to distribute it
hp-check[20309]: info: :under certain conditions. See COPYING file for more details.
hp-check[20309]: info: :
hp-check[20309]: info: :Note: hp-check can be run in three modes:
hp-check[20309]: info: :1. Compile-time check mode (-c or --compile): Use this mode before compiling the HPLIP supplied tarball (.tar.gz or .run) to determine
hp-check[20309]: info: :if the proper dependencies are installed to successfully compile HPLIP.                                                               
hp-check[20309]: info: :2. Run-time check mode (-r or --run): Use this mode to determine if a distro supplied package (.deb, .rpm, etc) or an already built   
hp-check[20309]: info: :HPLIP supplied tarball has the proper dependencies installed to successfully run.                                                     
hp-check[20309]: info: :3. Both compile- and run-time check mode (-b or --both) (Default): This mode will check both of the above cases (both compile- and    
hp-check[20309]: info: :run-time dependencies).                                                                                                               
hp-check[20309]: info: :
hp-check[20309]: info: :Check types:                                                                                                                          
hp-check[20309]: info: :a. EXTERNALDEP - External Dependencies                                                                                                
hp-check[20309]: info: :b. GENERALDEP - General Dependencies (required both at compile and run time)                                                          
hp-check[20309]: info: :c. COMPILEDEP - Compile time Dependencies                                                                                             
hp-check[20309]: info: :d. [All are run-time checks]                                                                                                          
hp-check[20309]: info: :PYEXT SCANCONF QUEUES PERMISSION                                                                                                      
hp-check[20309]: info: :
hp-check[20309]: info: :Status Types:
hp-check[20309]: info: :    OK
hp-check[20309]: info: :    MISSING       - Missing Dependency or Permission or Plug-in
hp-check[20309]: info: :    INCOMPAT      - Incompatible dependency-version or Plugin-version
hp-check[20309]: info: :
warning:  distro is not found in AUTH_TYPES
warning: unknown- version is not supported. Using unknown-0 versions dependencies to verify and install...
hp-check[20309]: info: :
hp-check[20309]: info: :---------------
hp-check[20309]: info: :| SYSTEM INFO |
hp-check[20309]: info: :---------------
hp-check[20309]: info: :
hp-check[20309]: info: : Kernel: 4.1.10 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 GNU/Linux
 Host: lenovo-t440s
 Proc: 4.1.10 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 GNU/Linux
 Distribution: unknown 
hp-check[20309]: info: : Bitness: 64 bit

hp-check[20309]: info: :
hp-check[20309]: info: :-----------------------
hp-check[20309]: info: :| HPLIP CONFIGURATION |
hp-check[20309]: info: :-----------------------
hp-check[20309]: info: :
hp-check[20309]: info: :HPLIP-Version: HPLIP 3.15.9
hp-check[20309]: info: :HPLIP-Home: /nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/share/hplip
warning: HPLIP-Installation: Auto installation is not supported for unknown distro   version 
hp-check[20309]: info: :
hp-check[20309]: info: :Current contents of '/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/etc/hp/hplip.conf' file:
hp-check[20309]: info: :# hplip.conf.  Generated from hplip.conf.in by configure.

[hplip]
version=3.15.9

[dirs]
home=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/share/hplip
run=/var/run
ppd=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/share/ppd/HP
ppdbase=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/share/ppd
doc=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/share/doc/hplip-3.15.9
html=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/share/doc/hplip-3.15.9
icon=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/share/applications
cupsbackend=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/lib/cups/backend
cupsfilter=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/lib/cups/filter
drv=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/share/cups/drv/hp
bin=/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/bin

# Following values are determined at configure time and cannot be changed.
[configure]
network-build=yes
libusb01-build=no
pp-build=no
gui-build=yes
scanner-build=yes
fax-build=yes
dbus-build=yes
cups11-build=no
doc-build=yes
shadow-build=no
hpijs-install=no
foomatic-drv-install=no
foomatic-ppd-install=no
foomatic-rip-hplip-install=no
hpcups-install=yes
cups-drv-install=yes
cups-ppd-install=no
internal-tag=3.15.9
restricted-build=no
ui-toolkit=qt4
qt3=no
qt4=yes
policy-kit=yes
lite-build=no
udev_sysfs_rules=no
hpcups-only-build=no
hpijs-only-build=no

hp-check[20309]: info: :
hp-check[20309]: info: :Current contents of '/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/var/lib/hp/hplip.state' file:
hp-check[20309]: info: :[plugin]
installed=1
eula=1
version=3.15.9

hp-check[20309]: info: :
hp-check[20309]: info: :Current contents of '~/.hplip/hplip.conf' file:
hp-check[20309]: info: :[last_used]
device_uri = hp:/net/HP_LaserJet_400_color_M451dw?ip=192.168.0.199
printer_name = LaserJet_400
working_dir = .

[settings]
systray_visible = 0
systray_messages = 0

[commands]
scan = /home/mk/.nix-profile/bin/xsane -V %SANE_URI%

[refresh]
rate = 30
enable = false
type = 1

[polling]
enable = false
interval = 5
device_list = 

[fax]
voice_phone = 
email_address = 

[upgrade]
notify_upgrade = false
last_upgraded_time = 1421532436.4791
pending_upgrade_time = 0
latest_available_version = 3.15.9

[installation]
date_time = 10/17/15 22:22:35
version = 3.15.9


hp-check[20309]: info: : <Package-name>        <Package-Desc>      <Required/Optional> <Min-Version> <Installed-Version> <Status>   <Comment>
hp-check[20309]: info: :
hp-check[20309]: info: :--------------------------
hp-check[20309]: info: :|  External Dependencies |
hp-check[20309]: info: :--------------------------
hp-check[20309]: info: :
hp-check[20309]: info: : gs                   GhostScript - PostScript and PDF language interpreter and previewer REQUIRED        7.05            9.15            OK         -
hp-check[20309]: info: : error: scanimage     scanimage - Shell scanning program                           OPTIONAL        1.0             -               MISSING    'scanimage needs to be installed'
hp-check[20309]: info: : xsane                xsane - Graphical scanner frontend for SANE                  OPTIONAL        0.9             0.999           OK         -
hp-check[20309]: info: : cups                 CUPS - Common Unix Printing System                           REQUIRED        1.1             2.0.4           OK         'CUPS Scheduler is running'
hp-check[20309]: info: : error: policykit     PolicyKit - Administrative policy framework                  OPTIONAL        -               0.113           MISSING    'policykit needs to be installed'
hp-check[20309]: info: : network              network -wget                                                OPTIONAL        -               1.16.3          OK         -
hp-check[20309]: info: : avahi-utils          avahi-utils                                                  OPTIONAL        -               0.6.31          OK         -
hp-check[20309]: info: : error: dbus          DBus - Message bus system                                    REQUIRED        -               1.8.20          MISSING    'DBUS may not be installed or not running'
hp-check[20309]: info: :
hp-check[20309]: info: :-------------------------
hp-check[20309]: info: :|  General Dependencies |
hp-check[20309]: info: :-------------------------
hp-check[20309]: info: :
hp-check[20309]: info: : error: libcrypto     libcrypto - OpenSSL cryptographic library                    REQUIRED        -               -               MISSING    'libcrypto needs to be installed'
hp-check[20309]: info: : python-dbus          Python DBus - Python bindings for DBus                       REQUIRED        0.80.0          1.2.0           OK         -
hp-check[20309]: info: : reportlab            Reportlab - PDF library for Python                           OPTIONAL        2.0             3.1.8           OK         -
hp-check[20309]: info: : error: python-notify Python libnotify - Python bindings for the libnotify Desktop notifications OPTIONAL        -               -               MISSING    'python-notify needs to be installed'
hp-check[20309]: info: : pyqt4                PyQt 4- Qt interface for Python (for Qt version 4.x)         REQUIRED        4.0             4.11.3          OK         -
hp-check[20309]: info: : python-xml           Python XML libraries                                         REQUIRED        -               2.1.0           OK         -
hp-check[20309]: info: : error: libusb        libusb - USB library                                         REQUIRED        -               1.0             MISSING    'libusb needs to be installed'
hp-check[20309]: info: : error: cups-image    CUPS image - CUPS image development files                    REQUIRED        -               2.0.4           MISSING    'cups-image needs to be installed'
hp-check[20309]: info: : error: libnetsnmp-devel libnetsnmp-devel - SNMP networking library development files REQUIRED        5.0.9           -               MISSING    'libnetsnmp-devel needs to be installed'
hp-check[20309]: info: : error: sane-devel    SANE - Scanning library development files                    REQUIRED        -               -               MISSING    'sane-devel needs to be installed'
hp-check[20309]: info: : pil                  PIL - Python Imaging Library (required for commandline scanning with hp-scan) OPTIONAL        -               1.1.7           OK         -
hp-check[20309]: info: : python2X             Python 2.2 or greater - Python programming language          REQUIRED        2.2             2.7.10          OK         -
hp-check[20309]: info: : pyqt4-dbus           PyQt 4 DBus - DBus Support for PyQt4                         REQUIRED        4.0             4.11.3          OK         -
hp-check[20309]: info: : error: libjpeg       libjpeg - JPEG library                                       REQUIRED        -               -               MISSING    'libjpeg needs to be installed'
hp-check[20309]: info: : error: libpthread    libpthread - POSIX threads library                           REQUIRED        -               2.21            MISSING    'libpthread needs to be installed'
hp-check[20309]: info: : error: python-devel  Python devel - Python development files                      REQUIRED        2.2             2.7.10          MISSING    'python-devel needs to be installed'
hp-check[20309]: info: : error: cups-devel    CUPS devel- Common Unix Printing System development files    REQUIRED        -               2.0.4           MISSING    'cups-devel needs to be installed'
hp-check[20309]: info: : error: sane          SANE - Scanning library                                      REQUIRED        -               -               MISSING    'sane needs to be installed'
hp-check[20309]: info: :
hp-check[20309]: info: :---------------
hp-check[20309]: info: :|  COMPILEDEP |
hp-check[20309]: info: :---------------
hp-check[20309]: info: :
hp-check[20309]: info: : error: libtool       libtool - Library building support services                  REQUIRED        -               -               MISSING    'libtool needs to be installed'
hp-check[20309]: info: : gcc                  gcc - GNU Project C and C++ Compiler                         REQUIRED        -               4.9.3           OK         -
hp-check[20309]: info: : make                 make - GNU make utility to maintain groups of programs       REQUIRED        3.0             4.1             OK         -
hp-check[20309]: info: :
hp-check[20309]: info: :----------------------
hp-check[20309]: info: :|  Python Extentions |
hp-check[20309]: info: :----------------------
hp-check[20309]: info: :
hp-check[20309]: info: : cupsext              CUPS-Extension                                               REQUIRED        -               3.15.9          OK         -
hp-check[20309]: info: : hpmudext             IO-Extension                                                 REQUIRED        -               3.15.9          OK         -
hp-check[20309]: info: :
hp-check[20309]: info: :-----------------------
hp-check[20309]: info: :|  Scan Configuration |
hp-check[20309]: info: :-----------------------
hp-check[20309]: info: :
hp-check[20309]: info: : scanext              Scan-SANE-Extension                                          REQUIRED        -               3.15.9          OK         -
hp-check[20309]: info: :'/nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/etc/sane.d/dll.conf' not found.
hp-check[20309]: info: :'/etc/sane.d/dll.d/hpaio' not found.
hp-check[20309]: info: :'/etc/sane.d/dll.d/hplip' not found.
error: 'hpaio' not found in SANE conf files. Is SANE installed?
hp-check[20309]: info: : error: hpaio         HPLIP-SANE-Backend                                           REQUIRED        -               3.15.9          MISSING    'hpaio not found in /nix/store/rakfyj38zc976pgz8pchyacp3zc645j0-hplip-3.15.9/etc/sane.d/dll.conf. hpaio needs to be added in this file.'
hp-check[20309]: info: :
hp-check[20309]: info: :-----------------------
hp-check[20309]: info: :|  Other Dependencies |
hp-check[20309]: info: :-----------------------
hp-check[20309]: info: :
hp-check[20309]: info: :
hp-check[20309]: info: :------------------------------
hp-check[20309]: info: :| DISCOVERED SCANNER DEVICES |
hp-check[20309]: info: :------------------------------
hp-check[20309]: info: :
hp-check[20309]: info: :
hp-check[20309]: info: :--------------------------
hp-check[20309]: info: :| DISCOVERED USB DEVICES |
hp-check[20309]: info: :--------------------------
hp-check[20309]: info: :
hp-check[20309]: info: :No devices found.
hp-check[20309]: info: :
hp-check[20309]: info: :---------------------------------
hp-check[20309]: info: :| INSTALLED CUPS PRINTER QUEUES |
hp-check[20309]: info: :---------------------------------
hp-check[20309]: info: :
hp-check[20309]: info: :
hp-check[20309]: info: :HP_LaserJet_400_color_M451dw
hp-check[20309]: info: :----------------------------
hp-check[20309]: info: :Type: Printer
hp-check[20309]: info: :Device URI: hp:/net/HP_LaserJet_400_color_M451dw?ip=192.168.0.199
hp-check[20309]: info: :PPD: /etc/cups/ppd/HP_LaserJet_400_color_M451dw.ppd
hp-check[20309]: info: :PPD Description: HP LJ 300-400 color M351-M451 Postscript (recommended)
hp-check[20309]: info: :Printer status: printer HP_LaserJet_400_color_M451dw is idle.  enabled since Sa 17 Okt 2015 22:22:19 CEST
    ready to print
hp-check[20309]: info: :Communication status: Good
hp-check[20309]: info: :
hp-check[20309]: info: :
hp-check[20309]: info: :--------------
hp-check[20309]: info: :| PERMISSION |
hp-check[20309]: info: :--------------
hp-check[20309]: info: :
hp-check[20309]: info: :
hp-check[20309]: info: :-----------
hp-check[20309]: info: :| SUMMARY |
hp-check[20309]: info: :-----------
hp-check[20309]: info: :
hp-check[20309]: info: :Missing Required Dependencies
hp-check[20309]: info: :-----------------------------
error: 'hpaio' package is missing/incompatible 
hp-check[20309]: info: :
hp-check[20309]: info: :Missing Optional Dependencies
hp-check[20309]: info: :-----------------------------
hp-check[20309]: info: :None

hp-check[20309]: info: :
hp-check[20309]: info: :Total Errors: 16
hp-check[20309]: info: :Total Warnings: 0
hp-check[20309]: info: :
hp-check[20309]: info: :Run 'hp-doctor' command to prompt and fix the issues. 
hp-check[20309]: info: :
hp-check[20309]: info: :Done.
```
So if you have any ideas how I can go on I'd really really happy!!
Throwing the printer away because of a incompatibility with NixOS would be sad :-\
