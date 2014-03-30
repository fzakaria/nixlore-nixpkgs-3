From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boinc: update to version 7.2.42
Date: Sun, 30 Mar 2014 17:45:26 +0000
Message-ID: <2077.patch.5d47d39bd152@nixpkgs.nixlore.dev>
In-Reply-To: <2077@nixpkgs.nixlore.dev>
References: <2077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2077/commits/5d47d39bd1522cf2d7bc2075617d3d720b0fa365
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new nixos module
---
 nixos/modules/misc/ids.nix                    |  1 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/boinc.nix         | 59 +++++++++++++++++++
 .../science/misc/boinc/default.nix            | 22 +++----
 .../science/misc/boinc/no-runscript.patch     | 13 ++++
 5 files changed, 82 insertions(+), 14 deletions(-)
 create mode 100644 nixos/modules/services/misc/boinc.nix
 create mode 100644 pkgs/applications/science/misc/boinc/no-runscript.patch

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 9c413e36d568..fd72c92bf020 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -123,6 +123,7 @@
       ngircd = 112;
       btsync = 113;
       minecraft = 114;
+      boinc = 115;
 
       # When adding a uid, make sure it doesn't match an existing gid.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 652a99e7c5a6..7fa2043453f6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -122,6 +122,7 @@
   ./services/mail/postfix.nix
   ./services/mail/spamassassin.nix
   ./services/misc/autofs.nix
+  ./services/misc/boinc.nix
   ./services/misc/cgminer.nix
   ./services/misc/dictd.nix
   ./services/misc/disnix.nix
diff --git a/nixos/modules/services/misc/boinc.nix b/nixos/modules/services/misc/boinc.nix
new file mode 100644
index 000000000000..d61f879472b8
--- /dev/null
+++ b/nixos/modules/services/misc/boinc.nix
@@ -0,0 +1,59 @@
+{ config, pkgs, ... }:
+
+with pkgs.lib;
+
+let
+  cfg = config.services.boinc;
+in
+{
+  options = {
+
+    services.boinc = {
+
+      enable = mkOption {
+        default = false;
+	description = "Whether to enable the Berkeley Open Infrastructure for Network Computing (BOINC) worker.";
+      };
+
+      home = mkOption {
+	default = "/var/lib/boinc";
+	description = "Location of BOINC work directory.";
+      };
+
+      user = mkOption {
+        default = "boinc";
+	description = "user that shall run BOINC.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    users.extraUsers.bonic = mkIf (cfg.user == "boinc") {
+      uid = config.ids.uids.boinc;
+      description = "BOINC user";
+    };
+
+    environment.systemPackages = [ pkgs.boinc ];
+
+    systemd.services.boinc = {
+      description = "Berkeley Open Infrastructure for Network Computing worker";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      path = [ pkgs.boinc ];
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${pkgs.boinc}/bin/boinc";
+        User = cfg.user;
+        WorkingDirectory="${config.services.boinc.home}";
+        CPUSchedulingPolicy = "idle";
+        IOSchedulingClass = "idle";
+      };
+    };
+
+    system.activationScripts.boinc = ''
+      mkdir -p "${cfg.home}"
+      chown -R "${cfg.user}" "${cfg.home}"
+    '';
+  };
+}
diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
index 0bc5c3cb7c7c..9ef1df91814a 100644
--- a/pkgs/applications/science/misc/boinc/default.nix
+++ b/pkgs/applications/science/misc/boinc/default.nix
@@ -3,12 +3,13 @@ mesa, libXmu, libXi, freeglut, libjpeg, libtool, wxGTK, xcbutil,
 sqlite, gtk, patchelf, libXScrnSaver, libnotify, libX11, libxcb }:
 
 stdenv.mkDerivation rec {
-  name = "boinc-7.0.44";
+  name = "boinc-${version}";
+  version = "7.2.42";
 
   src = fetchgit {
     url = "git://boinc.berkeley.edu/boinc-v2.git";
-    rev = "7c449b1fb8a681ceb27d6895751b62a2b3adf0f2";
-    sha256 = "0hdramyl9nip3gadp7xiaz8ngyld15i93d8ai1nsd04bmrvdfqia";
+    rev = "refs/tags/client_release/7.2/${version}";
+    sha256 = "1zifpi3mjgaj68fba6kammp3x7z8n2x164zz6fj91xfiapnan56j";
   };
 
   buildInputs = [ libtool automake autoconf m4 pkgconfig curl mesa libXmu libXi
@@ -16,16 +17,11 @@ stdenv.mkDerivation rec {
     libxcb xcbutil
   ];
 
-  postConfigure = ''
-    sed -i -e s,/etc,$out/etc, client/scripts/Makefile
-  '';
+  patches = [ ./no-runscript.patch ];
 
   NIX_LDFLAGS = "-lX11";
 
-  preConfigure = ''
-    ./_autosetup
-    configureFlags="$configureFlags --sysconfdir=$out/etc"
-  '';
+  preConfigure = "./_autosetup";
 
   enableParallelBuilding = true;
 
@@ -33,11 +29,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Free software for distributed and grid computing";
-
     homepage = http://boinc.berkeley.edu/;
-
-    license = "LGPLv2+";
-
+    license = stdenv.lib.licenses.lgpl21Plus;
     platforms = stdenv.lib.platforms.linux;  # arbitrary choice
+    maintainers = stdenv.lib.maintainers.emery;
   };
 }
diff --git a/pkgs/applications/science/misc/boinc/no-runscript.patch b/pkgs/applications/science/misc/boinc/no-runscript.patch
new file mode 100644
index 000000000000..0c0ff43167fe
--- /dev/null
+++ b/pkgs/applications/science/misc/boinc/no-runscript.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.am b/Makefile.am
+index 6322db1..9820912 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -21,7 +21,7 @@ if ENABLE_SERVER
+ endif
+ 
+ if ENABLE_CLIENT
+-   CLIENT_SUBDIRS = client client/scripts
++   CLIENT_SUBDIRS = client
+ endif
+ 
+ if ENABLE_MANAGER
