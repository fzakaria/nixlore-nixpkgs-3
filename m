From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome-keyring: add option to enable the daemon as systemd service
Date: Sun, 04 Mar 2018 14:27:40 +0000
Message-ID: <36296.patch.9994c094ca1f@nixpkgs.nixlore.dev>
In-Reply-To: <36296@nixpkgs.nixlore.dev>
References: <36296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36296/commits/9994c094ca1f609e7dd83038a6e4e8d196f4ffab
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my minimalistic i3 setup without any DE I don't have this daemon
running, so it's impossible for other services to talk to it even when
enabling this module.

I added an option which allows to start a user service running the
keyring daemon in the foreground to capture its output properly.
---
 .../desktops/gnome3/gnome-keyring.nix         | 33 +++++++++++++++----
 nixos/release.nix                             |  1 +
 nixos/tests/gnome-keyring.nix                 | 21 ++++++++++++
 3 files changed, 48 insertions(+), 7 deletions(-)
 create mode 100644 nixos/tests/gnome-keyring.nix

diff --git a/nixos/modules/services/desktops/gnome3/gnome-keyring.nix b/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
index aa1165ab3bba..4bd286b1c40a 100644
--- a/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
@@ -4,6 +4,10 @@
 
 with lib;
 
+let
+  cfg = config.services.gnome3.gnome-keyring;
+in
+
 {
 
   ###### interface
@@ -12,13 +16,15 @@ with lib;
 
     services.gnome3.gnome-keyring = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
+      enable = mkEnableOption "gnome-keyring";
+
+      enableService = mkEnableOption "gnome-keyring-daemon" // {
         description = ''
-          Whether to enable GNOME Keyring daemon, a service designed to
-          take care of the user's security credentials,
-          such as user names and passwords.
+          Whether to run a systemd service which runs the keyring daemon.
+
+          This is enabled by default if `services.gnome3.gnome-keyring.enable = true` and
+          the gnome3 DE is not enabled. If gnome3 is enabled, it will take care of the keyring daemon and this
+          option can be `false`.
         '';
       };
 
@@ -29,12 +35,25 @@ with lib;
 
   ###### implementation
 
-  config = mkIf config.services.gnome3.gnome-keyring.enable {
+  config = mkIf cfg.enable {
 
     environment.systemPackages = [ pkgs.gnome3.gnome-keyring ];
 
     services.dbus.packages = [ pkgs.gnome3.gnome-keyring pkgs.gnome3.gcr ];
 
+    services.gnome3.gnome-keyring.enableService = mkDefault (!config.services.xserver.desktopManager.gnome3.enable);
+
+    systemd.user.services.gnome-keyring-daemon = mkIf cfg.enableService {
+      description = "Runs the gnome-keyring daemon";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+
+      serviceConfig = {
+        Restart = "always";
+        ExecStart = "${pkgs.gnome3.gnome-keyring}/bin/gnome-keyring-daemon -f";
+      };
+    };
+
   };
 
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index d092a5b7552b..5e5da0ab6d4e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -268,6 +268,7 @@ in rec {
   tests.gocd-server = callTest tests/gocd-server.nix {};
   tests.gnome3 = callTest tests/gnome3.nix {};
   tests.gnome3-gdm = callTest tests/gnome3-gdm.nix {};
+  tests.gnome-keyring = callTest tests/gnome-keyring.nix {};
   tests.grafana = callTest tests/grafana.nix {};
   tests.graphite = callTest tests/graphite.nix {};
   tests.hardened = callTest tests/hardened.nix { };
diff --git a/nixos/tests/gnome-keyring.nix b/nixos/tests/gnome-keyring.nix
new file mode 100644
index 000000000000..0d06082804ff
--- /dev/null
+++ b/nixos/tests/gnome-keyring.nix
@@ -0,0 +1,21 @@
+import ./make-test.nix ({ pkgs, lib, ... }:
+
+with lib;
+
+{
+  name = "gnome-keyring";
+  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ ma27 ];
+
+  nodes.machine = {
+    imports = [ ./common/x11.nix ./common/user-account.nix ];
+    services.xserver.displayManager.auto.user = "bob";
+
+    services.gnome3.gnome-keyring.enable = true;
+  };
+
+  testScript = ''
+    $machine->start;
+    $machine->waitForX;
+    $machine->waitForUnit("gnome-keyring-daemon.service", "bob");
+  '';
+})
