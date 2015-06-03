From: "Carter Charbonneau" <zcarterc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make polkit optional in networkmanager and gtk+
Date: Wed, 03 Jun 2015 04:42:18 +0000
Message-ID: <8147.patch.642ca72e02e4@nixpkgs.nixlore.dev>
In-Reply-To: <8147@nixpkgs.nixlore.dev>
References: <8147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8147/commits/642ca72e02e491de861c48532843c680ff8a84a9
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`security.polkit.enable = false` now works (and doesn't pull in polkit with `nixpkgs.config.polkit = false`) on a basic (no DE or pulseaudio) gui system
---
 nixos/modules/security/polkit.nix                     |  2 +-
 nixos/modules/services/x11/xserver.nix                |  4 ++--
 pkgs/desktops/gnome-2/default.nix                     |  6 ++++--
 pkgs/desktops/gnome-2/platform/GConf/default.nix      |  7 ++++---
 pkgs/desktops/gnome-3/3.16/core/gconf/default.nix     |  6 ++++--
 pkgs/desktops/gnome-3/3.16/default.nix                |  6 ++++--
 pkgs/tools/networking/modemmanager/default.nix        |  6 +++---
 .../networking/network-manager-applet/default.nix     |  2 +-
 pkgs/tools/networking/network-manager/default.nix     |  9 ++++++---
 pkgs/top-level/all-packages.nix                       | 11 +++++++----
 10 files changed, 36 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 95b659d96f0f..1cd39fdb2289 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -15,7 +15,7 @@ in
     security.polkit.enable = mkOption {
       type = types.bool;
       default = true;
-      description = "Whether to enable PolKit.";
+      description = "Whether to enable PolKit. Set `nixpkgs.config.polkit = false` to disable polkit dependency in packages";
     };
 
     security.polkit.extraConfig = mkOption {
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 3348e8d0582c..e7c38eca4fd6 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -441,8 +441,8 @@ in
               choose between ‘programs.ssh.startAgent’ and ‘services.xserver.startGnuPGAgent’.
             '';
         }
-        { assertion = config.security.polkit.enable;
-          message = "X11 requires Polkit to be enabled (‘security.polkit.enable = true’).";
+        { assertion = if config.services.xserver.displayManager.desktopManagerHandlesLidAndPower then config.security.polkit.enable else true;
+          message = "services.xserver.displayManager.desktopManagerHandlesLidAndPower requires Polkit to be enabled to use systemd-inhibit in the X session script (‘security.polkit.enable = true’).";
         }
       ];
 
diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 54e397fd4746..3168c191e2f6 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -1,5 +1,5 @@
 { callPackage, self, stdenv, gettext, gvfs, libunique, bison2
-, libstartup_notification, overrides ? {} }:
+, libstartup_notification, overrides ? {}, config }:
 
 let overridden = set // overrides; set = with overridden; {
   # Backward compatibility.
@@ -32,7 +32,9 @@ let overridden = set // overrides; set = with overridden; {
 
   libgtkhtml = callPackage ./platform/libgtkhtml { };
 
-  GConf = callPackage ./platform/GConf { };
+  GConf = callPackage ./platform/GConf {
+    polkitSupport = config.polkit or true;
+  };
 
   gconfmm = callPackage ./platform/gconfmm { };
 
diff --git a/pkgs/desktops/gnome-2/platform/GConf/default.nix b/pkgs/desktops/gnome-2/platform/GConf/default.nix
index db51a5f8962a..8e3408c9021b 100644
--- a/pkgs/desktops/gnome-2/platform/GConf/default.nix
+++ b/pkgs/desktops/gnome-2/platform/GConf/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, dbus_glib, glib, ORBit2, libxml2
-, polkit, intltool, dbus_libs, gtk ? null, withGtk ? false }:
+, polkit, intltool, dbus_libs, gtk ? null, withGtk ? false, polkitSupport ? true }:
 
 assert withGtk -> (gtk != null);
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   buildInputs = [ ORBit2 dbus_libs dbus_glib libxml2 ]
     # polkit requires pam, which requires shadow.h, which is not available on
     # darwin
-    ++ stdenv.lib.optional (!stdenv.isDarwin) polkit
+    ++ stdenv.lib.optional ((!stdenv.isDarwin) && polkitSupport) polkit
     ++ stdenv.lib.optional withGtk gtk;
 
   propagatedBuildInputs = [ glib ];
@@ -25,5 +25,6 @@ stdenv.mkDerivation {
 
   configureFlags = stdenv.lib.optional withGtk "--with-gtk=2.0"
     # fixes the "libgconfbackend-oldxml.so is not portable" error on darwin
-    ++ stdenv.lib.optional stdenv.isDarwin [ "--enable-static" ];
+    ++ stdenv.lib.optional stdenv.isDarwin [ "--enable-static" ]
+    ++ stdenv.lib.optional (!polkitSupport) "--disable-defaults-service";
 }
diff --git a/pkgs/desktops/gnome-3/3.16/core/gconf/default.nix b/pkgs/desktops/gnome-3/3.16/core/gconf/default.nix
index a4cb3e8c1464..07dab49ca21c 100644
--- a/pkgs/desktops/gnome-3/3.16/core/gconf/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/core/gconf/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, dbus_glib, gnome3 ? null, glib, libxml2
-, intltool, polkit, orbit, withGtk ? false }:
+, intltool, polkit, orbit, withGtk ? false, polkitSupport ? true }:
 
 assert withGtk -> (gnome3 != null);
 
@@ -18,9 +18,11 @@ stdenv.mkDerivation rec {
     sha256 = "0k3q9nh53yhc9qxf1zaicz4sk8p3kzq4ndjdsgpaa2db0ccbj4hr";
   };
 
-  buildInputs = [ libxml2 polkit orbit ] ++ stdenv.lib.optional withGtk gnome3.gtk;
+  buildInputs = [ libxml2 orbit ] ++ stdenv.lib.optional withGtk gnome3.gtk
+                                  ++ stdenv.lib.optional polkitSupport polkit;
   propagatedBuildInputs = [ glib dbus_glib  ];
   nativeBuildInputs = [ pkgconfig intltool ];
+  configureFlags = stdenv.lib.optional (!polkitSupport) "--disable-defaults-service";
 
   # ToDo: ldap reported as not found but afterwards reported as supported
 
diff --git a/pkgs/desktops/gnome-3/3.16/default.nix b/pkgs/desktops/gnome-3/3.16/default.nix
index 6899ed855c7d..38a5e78b9351 100644
--- a/pkgs/desktops/gnome-3/3.16/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/default.nix
@@ -1,4 +1,4 @@
-{ pkgs }:
+{ pkgs, config }:
 
 let
 
@@ -87,7 +87,9 @@ let
 
   evolution_data_server = callPackage ./core/evolution-data-server { };
 
-  gconf = callPackage ./core/gconf { };
+  gconf = callPackage ./core/gconf {
+    polkitSupport = config.polkit or true;
+  };
 
   geocode_glib = callPackage ./core/geocode-glib { };
 
diff --git a/pkgs/tools/networking/modemmanager/default.nix b/pkgs/tools/networking/modemmanager/default.nix
index 77c71f38331c..1266d8be7ea7 100644
--- a/pkgs/tools/networking/modemmanager/default.nix
+++ b/pkgs/tools/networking/modemmanager/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, udev, libgudev, polkit, dbus_glib, ppp, intltool, pkgconfig, libmbim, libqmi }:
+{ stdenv, fetchurl, udev, polkit, libgudev, dbus_glib, ppp, intltool, pkgconfig, libmbim, libqmi, polkitSupport ? true, lib }:
 
 stdenv.mkDerivation rec {
   name = "ModemManager-${version}";
@@ -11,10 +11,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ intltool pkgconfig ];
 
-  buildInputs = [ udev libgudev polkit dbus_glib ppp libmbim libqmi ];
+  buildInputs = [ udev libgudev dbus_glib ppp libmbim libqmi ] ++ lib.optional polkitSupport polkit;
 
   configureFlags = [
-    "--with-polkit"
+    (lib.optional polkitSupport "--with-polkit")
     "--with-udev-base-dir=$(out)/lib/udev"
     "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
     "--sysconfdir=/etc"
diff --git a/pkgs/tools/networking/network-manager-applet/default.nix b/pkgs/tools/networking/network-manager-applet/default.nix
index 93ab1266c6ba..f9eb57ae8345 100644
--- a/pkgs/tools/networking/network-manager-applet/default.nix
+++ b/pkgs/tools/networking/network-manager-applet/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gnome3.gtk libglade networkmanager libnotify libsecret dbus_glib gsettings_desktop_schemas
-    polkit isocodes makeWrapper udev libgudev gnome3.gconf gnome3.libgnome_keyring
+    isocodes makeWrapper udev libgudev gnome3.gconf gnome3.libgnome_keyring
   ];
 
   nativeBuildInputs = [ intltool pkgconfig ];
diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 5b2e14d033a9..6c66acf6c11b 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -1,7 +1,9 @@
 { stdenv, fetchurl, intltool, wirelesstools, pkgconfig, dbus_glib, xz
 , udev, libgudev, libnl, libuuid, polkit, gnutls, ppp, dhcp, dhcpcd, iptables
 , libgcrypt, dnsmasq, avahi, bind, perl, bluez5, substituteAll, readline
-, gobjectIntrospection, modemmanager, openresolv, libndp, newt, libsoup }:
+, gobjectIntrospection, modemmanager, openresolv, libndp, newt, libsoup
+, polkitSupport ? true
+, lib }:
 
 stdenv.mkDerivation rec {
   name = "network-manager-${version}";
@@ -42,10 +44,11 @@ stdenv.mkDerivation rec {
     "--with-modem-manager-1"
     "--with-nmtui"
     "--with-libsoup=yes"
+    (lib.optional (!polkitSupport) "--enable-polkit=disabled")
   ];
 
-  buildInputs = [ wirelesstools udev libgudev libnl libuuid polkit ppp libndp
-                  xz bluez5 dnsmasq gobjectIntrospection modemmanager readline newt libsoup ];
+  buildInputs = [ wirelesstools udev libgudev libnl libuuid ppp libndp
+                  xz bluez5 dnsmasq gobjectIntrospection modemmanager readline newt libsoup ] ++ lib.optional polkitSupport polkit;
 
   propagatedBuildInputs = [ dbus_glib gnutls libgcrypt ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 034fcc8d0df5..c44cc40571dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2269,9 +2269,9 @@ let
 
   mktorrent = callPackage ../tools/misc/mktorrent { };
 
-  modemmanager = callPackage ../tools/networking/modemmanager {};
-
-  modsecurity_standalone = callPackage ../tools/security/modsecurity { };
+  modemmanager = callPackage ../tools/networking/modemmanager {
+    polkitSupport = config.polkit or true;
+  };
 
   monit = callPackage ../tools/system/monit { };
 
@@ -2373,9 +2373,12 @@ let
   netselect = callPackage ../tools/networking/netselect { };
 
   # stripped down, needed by steam
+  # TODO: polkit
   networkmanager098 = callPackage ../tools/networking/network-manager/0.9.8.nix { };
 
-  networkmanager = callPackage ../tools/networking/network-manager { };
+  networkmanager = callPackage ../tools/networking/network-manager {
+    polkitSupport = config.polkit or true;
+  };
 
   networkmanager_openvpn = callPackage ../tools/networking/network-manager/openvpn.nix { };
 
