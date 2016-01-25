From: "Slawomir Gonet" <slawek@otwiera.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sanoid: mostly usable, problems with syncoid
Date: Mon, 25 Jan 2016 15:59:37 +0000
Message-ID: <12609.patch.502640df8502@nixpkgs.nixlore.dev>
In-Reply-To: <12609@nixpkgs.nixlore.dev>
References: <12609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12609/commits/502640df85025d04476248580e7ffc100df33fbf
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sanoid is mostly usable right now.
Syncoid has problems with binary files location (expects specific
utilities like mbuffer and zfs to be present on the same location on
both local and remote hosts (what is problematic on NixOS).
---
 lib/maintainers.nix                      |   1 +
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/backup/sanoid.nix | 196 +++++++++++++++++++++++
 pkgs/tools/backup/sanoid/default.nix     |  50 ++++++
 pkgs/top-level/all-packages.nix          |   2 +
 pkgs/top-level/perl-packages.nix         |  14 ++
 6 files changed, 264 insertions(+)
 create mode 100644 nixos/modules/services/backup/sanoid.nix
 create mode 100644 pkgs/tools/backup/sanoid/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index def1c4a22d96..bcca3f85db03 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -227,6 +227,7 @@
   olcai = "Erik Timan <dev@timan.info>";
   orbitz = "Malcolm Matalka <mmatalka@gmail.com>";
   osener = "Ozan Sener <ozan@ozansener.com>";
+  otwieracz = "Slawomir Gonet <slawek@otwiera.cz>";
   oxij = "Jan Malakhovski <oxij@oxij.org>";
   page = "Carles Pagès <page@cubata.homelinux.net>";
   paholg = "Paho Lurie-Gregg <paho@paholg.com>";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ff61877c23d..1cbb32b7f4f5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -112,6 +112,7 @@
   ./services/backup/rsnapshot.nix
   ./services/backup/sitecopy-backup.nix
   ./services/backup/tarsnap.nix
+  ./services/backup/sanoid.nix
   ./services/cluster/fleet.nix
   ./services/cluster/kubernetes.nix
   ./services/cluster/panamax.nix
diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
new file mode 100644
index 000000000000..2d02278df23f
--- /dev/null
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -0,0 +1,196 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.sanoid;
+  
+  makeConfigPart = name: cfg:
+  ''
+    [${name}]
+    ${optionalString (cfg.useTemplate != null) "use_template=${cfg.useTemplate}"}
+    ${optionalString (cfg.hourly != null) "hourly=${toString cfg.hourly}"}
+    ${optionalString (cfg.daily != null) "daily=${toString cfg.daily}"}
+    ${optionalString (cfg.monthly != null) "monthly=${toString cfg.monthly}"}
+    ${optionalString (cfg.yearly != null) "yearly=${toString cfg.yearly}"}
+    ${optionalString (cfg.recursive == true) "recursive=yes"}
+    ${optionalString (cfg.recursive == false) "recursive=no"}
+    ${optionalString (cfg.processChildrenOnly == true) "process_children_only=yes"}
+    ${optionalString (cfg.processChildrenOnly == false) "process_children_only=no"}
+    ${optionalString (cfg.autosnap == true) "autosnap=yes"}
+    ${optionalString (cfg.autosnap == false) "autosnap=no"}
+    ${optionalString (cfg.autoprune == true) "autoprune=yes"}
+    ${optionalString (cfg.autoprune == false) "autoprune=no"}
+  '';
+in
+{
+  options = {
+    services.sanoid = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable periodic Sanoid runs.
+        '';
+      };
+
+      period = mkOption {
+        type = types.str;
+        default = "* * * * *";
+        description = ''
+          Cron period to run Sanoid at.
+        '';
+      };
+
+      datasets = mkOption {
+        type = types.attrsOf (types.submodule (
+          {
+            options = {
+              hourly = mkOption {
+                type = types.nullOr types.int;
+                default = null;
+                description = ''
+                  Number of hourly snapshots to keep.
+                '';
+              };
+              
+              daily = mkOption {
+                type = types.nullOr types.int;
+                default = null;
+                description = ''
+                  Number of daily snapshots to keep.
+                '';
+              };
+              
+              monthly = mkOption {
+                type = types.nullOr types.int;
+                default = null;
+                description = ''
+                  Number of monthly snapshots to keep.
+                '';
+              };
+              
+              yearly = mkOption {
+                type = types.nullOr types.int;
+                default = null;
+                description = ''
+                  Number of yearly snapshots to keep.
+                '';
+              };
+              
+              autosnap = mkOption {
+                type = types.nullOr types.bool;
+                default = null;
+                description = ''
+                  Create snapshots automatically.
+                '';
+              };
+              
+              autoprune = mkOption {
+                type = types.nullOr types.bool;
+                default = null;
+                description = ''
+                  Prune old snapshots automatically.
+                '';
+              };
+recursive = mkOption {
+                type = types.nullOr types.bool;
+                default = false;
+                description = ''
+                  Perform recursive snapshots?
+                '';
+              };
+
+              processChildrenOnly = mkOption {
+                type = types.nullOr types.bool;
+                default = false;
+                description = ''
+                  Process only children snapshots.
+                '';
+              };
+
+              useTemplate = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = ''
+                  Name of template to use.
+                '';
+              };
+            };
+          }
+        ));
+
+        default = {};
+
+        example = literalExample ''
+          services.sanoid = {
+            enable = true;
+            datasets = {
+              template_production = {
+                hourly = 36;
+                daily = 30;
+                monthly = 3;
+                yearly = 0;
+                autoprune = true;
+                autosnap = true;
+              };
+              "data/home" = {
+                useTemplate = "prodution";
+              };
+              "data/images" = {
+                useTemplate = "prodution";
+                recursive = true;
+                processChildrenOnly = true;
+              };
+              "data/images/win7" = {
+                hourly = 4;
+              };
+            };
+          };
+        '';
+
+        description = ''
+          Policy-driven snapshot management and replication tools. Currently using ZFS
+          for underlying next-gen storage, with explicit plans to support btrfs when
+          btrfs becomes more reliable. Primarily intended for Linux, but BSD use is
+          supported and reasonably frequently tested. http://www.openoid.net/products/
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.etc.sanoidConf = {
+      enable = true;
+      target = "sanoid.conf";
+      text = (concatStringsSep "\n\n" (mapAttrsToList (name: cfg: makeConfigPart name cfg) cfg.datasets));
+    };
+
+    environment.systemPackages = [ pkgs.sanoid pkgs.mbuffer ];
+
+    systemd.services."sanoid-run" = {
+      description = "Perform Sanoid run according to configuration.";
+      requires    = [ "zfs.target" ];
+      after       = [ "zfs.target" ];
+
+      path = [ pkgs.sanoid pkgs.zfs ];
+
+      script = ''
+        sanoid --cron
+      '';
+
+      serviceConfig = {
+        IOSchedulingClass = "idle";
+        NoNewPrivileges = "true";
+        CapabilityBoundingSet = "CAP_DAC_READ_SEARCH";
+        PermissionsStartOnly = "true";
+      };
+    };
+
+    systemd.timers.sanoid-run = {
+      timerConfig.OnCalendar = "minutely";
+      timerConfig.Persistent = "true";
+      wantedBy = [ "timers.target" ];
+    };
+  };
+}
diff --git a/pkgs/tools/backup/sanoid/default.nix b/pkgs/tools/backup/sanoid/default.nix
new file mode 100644
index 000000000000..4f72888d08fd
--- /dev/null
+++ b/pkgs/tools/backup/sanoid/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchFromGitHub, zfs, procps, openssh, pv, mbuffer, sudo, coreutils, perl, perlPackages, lzop, gzip }:
+
+stdenv.mkDerivation rec {
+  name = "sanoid-${version}";
+  version = "1.4.4";
+
+  src = fetchFromGitHub {
+    owner = "jimsalterjrs";
+    repo = "sanoid";
+    rev = "633c5e237d375689a43bc6de4ab78714dcb8d4e1";
+    sha256 = "1qfrqb13hscb118z5z1q2bjpxynqlby8xxl14kfza1nvnqnrllk7";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/etc
+
+    install -m 755 findoid $out/bin/findoid
+    install -m 755 sanoid $out/bin/sanoid
+    install -m 755 sleepymutex $out/bin/sleepymutex
+    install -m 755 syncoid $out/bin/syncoid
+    install -m 644 sanoid.defaults.conf $out/etc/sanoid.defaults.conf
+    
+    substituteInPlace $out/bin/findoid --replace '/sbin/zfs' ${zfs}/bin/zfs
+    substituteInPlace $out/bin/findoid --replace '/usr/bin/perl' ${perl}/bin/perl
+    substituteInPlace $out/bin/sanoid --replace '/sbin/zfs' ${zfs}/bin/zfs
+    substituteInPlace $out/bin/sanoid --replace '/bin/ps' ${procps}/bin/ps
+    substituteInPlace $out/bin/sanoid --replace '/etc/sanoid' $out/etc
+    substituteInPlace $out/bin/sanoid --replace "\$args{'configdir'}/sanoid.conf" /etc/sanoid.conf
+    substituteInPlace $out/bin/sanoid --replace '/usr/bin/perl' "${perl}/bin/perl -I${perlPackages.ConfigIniFiles}/${perl.libPrefix}"
+    substituteInPlace $out/bin/syncoid --replace '/sbin/zfs' '/usr/bin/env zfs'
+    substituteInPlace $out/bin/syncoid --replace '/usr/bin/ssh' ${openssh}/bin/ssh
+    substituteInPlace $out/bin/syncoid --replace '/usr/bin/pv' ${pv}/bin/pv
+    substituteInPlace $out/bin/syncoid --replace '/usr/bin/mbuffer' '/usr/bin/env mbuffer'
+    substituteInPlace $out/bin/syncoid --replace '/usr/bin/sudo' '/usr/bin/env sudo'
+    substituteInPlace $out/bin/syncoid --replace '/bin/ls' ${coreutils}/bin/ls
+    substituteInPlace $out/bin/syncoid --replace '/usr/bin/perl' ${perl}/bin/perl
+    substituteInPlace $out/bin/syncoid --replace '/bin/gzip' '/usr/bin/env gzip'
+    substituteInPlace $out/bin/syncoid --replace '/bin/zcat' '/usr/bin/env zcat'
+    substituteInPlace $out/bin/syncoid --replace '/usr/bin/lzop' '/usr/bin/env lzop'
+  '';
+
+  meta = {
+    description = "Policy-driven snapshot management and replication tools for ZFS.";
+    homepage    = "http://www.openoid.net/products/";
+    license     = stdenv.lib.licenses.gpl3;
+    platforms   = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ otwieracz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9d1569b24e8..ecf9845e9521 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3245,6 +3245,8 @@ let
 
   talkfilters = callPackage ../misc/talkfilters {};
 
+  sanoid = callPackage ../tools/backup/sanoid { };
+  
   tarsnap = callPackage ../tools/backup/tarsnap { };
 
   tcpcrypt = callPackage ../tools/security/tcpcrypt { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1e8dfa91d2d2..39135d193fae 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2031,6 +2031,20 @@ let self = _self // overrides; _self = with self; {
       maintainers = [ maintainers.rycee ];
     };
   };
+  
+  ConfigIniFiles = buildPerlPackage rec {
+    name = "Config-IniFiles-2.38";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/W/WA/WADG/${name}.tar.gz";
+      sha256 = "0cz5gz5qk729nrbmamz84i3335cc3vfzz8z450crrvzip4isdpgc";
+    };
+#    propagatedBuildInputs = [ MixinLinewise ];
+    meta = {
+      description = "A module for reading .ini-style configuration files.";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = [ maintainers.otwieracz ];
+    };
+  };
 
   ConfigMerge = buildPerlPackage {
     name = "Config-Merge-1.04";
