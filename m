From: "Kyle Copperfield" <kmcopper@danwin1210.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ksmtuned: init at 0.1.0
Date: Wed, 20 Nov 2019 17:22:01 +0000
Message-ID: <73823.patch.da396717edcb@nixpkgs.nixlore.dev>
In-Reply-To: <73823@nixpkgs.nixlore.dev>
References: <73823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73823/commits/da396717edcbc93ad8f1a650f77e391422ea61e2
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds ksmtuned and a corresponding service unit.
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/ksmtuned.nix  |  34 ++++++
 .../virtualization/ksmtuned/default.nix       |  25 +++++
 .../virtualization/ksmtuned/ksmtuned.patch    | 105 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 5 files changed, 167 insertions(+)
 create mode 100644 nixos/modules/services/hardware/ksmtuned.nix
 create mode 100644 pkgs/applications/virtualization/ksmtuned/default.nix
 create mode 100644 pkgs/applications/virtualization/ksmtuned/ksmtuned.patch

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df08ac2959ed..1675d3bcef49 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -346,6 +346,7 @@
   ./services/hardware/illum.nix
   ./services/hardware/interception-tools.nix
   ./services/hardware/irqbalance.nix
+  ./services/hardware/ksmtuned.nix
   ./services/hardware/lcd.nix
   ./services/hardware/lirc.nix
   ./services/hardware/nvidia-optimus.nix
diff --git a/nixos/modules/services/hardware/ksmtuned.nix b/nixos/modules/services/hardware/ksmtuned.nix
new file mode 100644
index 000000000000..dcc265ca8e89
--- /dev/null
+++ b/nixos/modules/services/hardware/ksmtuned.nix
@@ -0,0 +1,34 @@
+#
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.ksmtuned;
+
+in
+{
+  options.services.ksmtuned.enable = mkEnableOption "ksmtuned daemon";
+
+  config = mkIf cfg.enable {
+
+    systemd.services = {
+      ksmtuned = {
+        description = "Kernel Samepage Merging (KSM) Tuning Daemon";
+        path = [ pkgs.ksmtuned ];
+	unitConfig.ConditionVirtualization = "no";
+	after = [ "ksm.service" ];
+	requires = [ "ksm.service" ];
+        serviceConfig = {
+          ExecStart = "${pkgs.ksmtuned}/bin/ksmtuned";
+        };
+        wantedBy = [ "multi-user.target" ];
+      };
+    };
+
+    environment.systemPackages = [ pkgs.ksmtuned ];
+
+  };
+
+}
diff --git a/pkgs/applications/virtualization/ksmtuned/default.nix b/pkgs/applications/virtualization/ksmtuned/default.nix
new file mode 100644
index 000000000000..f2600e25f9bf
--- /dev/null
+++ b/pkgs/applications/virtualization/ksmtuned/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, patch, meson, ninja, ... }:
+
+stdenv.mkDerivation rec {
+  pname = "ksmtuned";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ksmtuned";
+    repo = "ksmtuned";
+    rev = "v${version}";
+    sha256 = "188j4i14ldqs8bvbzl9mqhxdz5wxxic73i7rdffpsvr2sy0hncwv";
+  };
+
+  patches = [ ./ksmtuned.patch ];
+
+  nativeBuildInputs = [ meson ninja ];
+
+  meta = with stdenv.lib; {
+    description = "ksmtuned daemon for KSM merge tuning.";
+    homepage = "https://github.com/ksmtuned/ksmtuned";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ kmcopper ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/virtualization/ksmtuned/ksmtuned.patch b/pkgs/applications/virtualization/ksmtuned/ksmtuned.patch
new file mode 100644
index 000000000000..63102ffd4038
--- /dev/null
+++ b/pkgs/applications/virtualization/ksmtuned/ksmtuned.patch
@@ -0,0 +1,105 @@
+diff --git a/meson.build b/meson.build
+index 7e86649..b8bead1 100644
+--- a/meson.build
++++ b/meson.build
+@@ -5,49 +5,12 @@ project(
+ )
+ 
+ conf_data = configuration_data()
+-conf_data.set('LIBEXECDIR',
+-              join_paths(get_option('prefix'), get_option('libexecdir')))
+-conf_data.set('SBINDIR',
+-              join_paths(get_option('prefix'), get_option('sbindir')))
+-conf_data.set('SYSCONFDIR',
+-              join_paths(get_option('prefix'), get_option('sysconfdir')))
+-
+-executable(
+-    'ksmctl',
+-    sources: 'src/ksmctl.c',
+-    install_dir: conf_data.get('LIBEXECDIR'),
+-    install: true,
+-)
+-
+-if get_option('redhat-sysconfig')
+-  install_data(
+-      'data/sysconfig/ksm',
+-      install_dir: join_paths(conf_data.get('SYSCONFDIR'), 'sysconfig'),
+-  )
+-endif
+-
+-install_data(
+-    'data/ksmtuned.conf',
+-    install_dir: conf_data.get('SYSCONFDIR'),
+-)
++conf_data.set('BINDIR',
++              join_paths(get_option('prefix'), get_option('bindir')))
+ 
+ configure_file(
+-    input: 'src/ksmtuned.sh.in',
++    input: 'src/ksmtuned.sh',
+     output: 'ksmtuned',
+     configuration: conf_data,
+-    install_dir: conf_data.get('SBINDIR'),
+-)
+-
+-configure_file(
+-    input: 'data/ksmtuned.service.in',
+-    output: 'ksmtuned.service',
+-    configuration: conf_data,
+-    install_dir: '/usr/lib/systemd/system/',
+-)
+-
+-configure_file(
+-    input: 'data/ksm.service.in',
+-    output: 'ksm.service',
+-    configuration: conf_data,
+-    install_dir: '/usr/lib/systemd/system/',
++    install_dir: conf_data.get('BINDIR'),
+ )
+diff --git a/src/ksmtuned.sh.in b/src/ksmtuned.sh
+similarity index 91%
+rename from src/ksmtuned.sh.in
+rename to src/ksmtuned.sh
+index 08a4ca7..30854c8 100755
+--- a/src/ksmtuned.sh.in
++++ b/src/ksmtuned.sh
+@@ -18,10 +18,6 @@
+ #
+ # needs testing and ironing. contact danken@redhat.com if something breaks.
+ 
+-if [ -f @SYSCONFDIR@/ksmtuned.conf ]; then
+-    . @SYSCONFDIR@/ksmtuned.conf
+-fi
+-
+ debug() {
+     if [ -n "$DEBUG" ]; then
+         s="`/bin/date`: $*"
+@@ -123,18 +119,15 @@ function nothing () {
+     :
+ }
+ 
+-loop () {
+-    trap nothing SIGUSR1
+-    while true
+-    do
+-        sleep $KSM_MONITOR_INTERVAL &
+-        wait $!
+-        adjust
+-    done
++function cleanup () {
++     KSMCTL stop
++     exit
+ }
+ 
+-PIDFILE=${PIDFILE-/var/run/ksmtune.pid}
+-if touch "$PIDFILE"; then
+-  loop &
+-  echo $! > "$PIDFILE"
+-fi
++trap cleanup SIGHUP
++trap nothing SIGUSR1
++while true; do
++      sleep $KSM_MONITOR_INTERVAL &
++      wait $!
++      adjust
++done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef0e9fb15131..8665ac2fefd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17090,6 +17090,8 @@ in
 
   kmod-debian-aliases = callPackage ../os-specific/linux/kmod-debian-aliases { };
 
+  ksmtuned = callPackages ../applications/virtualization/ksmtuned { };
+
   libcap = callPackage ../os-specific/linux/libcap { };
 
   libcap_ng = callPackage ../os-specific/linux/libcap-ng {
