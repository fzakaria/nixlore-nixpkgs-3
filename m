From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dropbox: new module
Date: Tue, 21 Apr 2020 17:18:39 +0000
Message-ID: <85699.patch.c8d7d38feade@nixpkgs.nixlore.dev>
In-Reply-To: <85699@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699/commits/c8d7d38feade8ef1f7139104416434f37bec1617
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/dropbox.nix | 73 +++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 nixos/modules/services/networking/dropbox.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df08ac2959ed..12cf3abaf9a9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -603,6 +603,7 @@
   ./services/networking/dnscrypt-wrapper.nix
   ./services/networking/dnsdist.nix
   ./services/networking/dnsmasq.nix
+  ./services/networking/dropbox.nix
   ./services/networking/ejabberd.nix
   ./services/networking/epmd.nix
   ./services/networking/eternal-terminal.nix
diff --git a/nixos/modules/services/networking/dropbox.nix b/nixos/modules/services/networking/dropbox.nix
new file mode 100644
index 000000000000..bfacfd42d06b
--- /dev/null
+++ b/nixos/modules/services/networking/dropbox.nix
@@ -0,0 +1,73 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.dropbox;
+
+in
+
+{
+  ###### interface
+
+  options.services.dropbox = {
+
+    enable = mkEnableOption ''
+      Whether to enable the dropbox service globally.
+    '';
+
+    install = mkEnableOption ''
+      Whether to install a user service for the dropbox daemon. Once
+      the service is started, the Dropbox desktop app is available.
+
+      The service must be manually started for each user with
+      "systemctl --user start dropbox" or globally through
+      <varname>services.dropbox.enable</varname>.
+    '';
+
+    openFirewall = mkEnableOption ''
+      Open ports in the firewall for Dropbox.
+
+      UDP: 17500
+      TCP: 17500
+    '';
+
+  };
+
+  ###### implementation
+
+  config = mkIf (cfg.enable || cfg.install) {
+
+    environment.systemPackages = with pkgs; [ dropbox-cli ];
+
+    systemd.user.services.dropbox = {
+      description = "Dropbox daemon";
+      after = [ "xembedsniproxy.service" ];
+      wants = [ "xembedsniproxy.service" ];
+      environment = {
+        QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;
+        QML2_IMPORT_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtQmlPrefix;
+      };
+      serviceConfig = {
+        ExecStart = "${pkgs.dropbox.out}/bin/dropbox";
+        ExecReload = "${pkgs.coreutils.out}/bin/kill -HUP $MAINPID";
+        KillMode = "control-group"; # upstream recommends process
+        Restart = "on-failure";
+        PrivateTmp = true;
+        ProtectSystem = "full";
+        Nice = 10;
+      };
+    } // optionalAttrs cfg.enable {
+      wantedBy = [ "graphical-session.target" ];
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 17500 ];
+      allowedUDPPorts = [ 17500 ];
+    };
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ romildo ];
+
+}
