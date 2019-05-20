From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/sylkserver: init
Date: Mon, 20 May 2019 17:00:36 +0000
Message-ID: <61756.patch.a1ffed80f6dd@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756/commits/a1ffed80f6dd5ec091ab13c7481a9ad6f30feba1
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  3 +-
 .../services/networking/sylkserver.nix        | 60 +++++++++++++++++++
 2 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/networking/sylkserver.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8c6e8766cd9c..8de7fc686f74 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -725,9 +725,10 @@
   ./services/networking/stubby.nix
   ./services/networking/supplicant.nix
   ./services/networking/supybot.nix
-  ./services/networking/syncthing.nix
+  ./services/networking/sylkserver.nix
   ./services/networking/syncthing-relay.nix
   ./services/networking/syncplay.nix
+  ./services/networking/syncthing.nix
   ./services/networking/tcpcrypt.nix
   ./services/networking/teamspeak3.nix
   ./services/networking/tedicross.nix
diff --git a/nixos/modules/services/networking/sylkserver.nix b/nixos/modules/services/networking/sylkserver.nix
new file mode 100644
index 000000000000..55666c066c6e
--- /dev/null
+++ b/nixos/modules/services/networking/sylkserver.nix
@@ -0,0 +1,60 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.sylkserver;
+in
+{
+  options.services.sylkserver = {
+    enable = mkEnableOption "SIP/WebRTC Application Server";
+
+    package = mkOption {
+      default = pkgs.sylkserver;
+      defaultText = "pkgs.sylkserver";
+      type = types.package;
+      description = "
+        Sylk server package to use.
+      ";
+    };
+
+    configDir = mkOption {
+      type = types.path;
+      default = "/etc/sylkserver";
+      description = ''
+        Path that contains all the configuration files.
+
+        See <link
+        xlink:href="https://github.com/AGProjects/sylkserver/"/>
+        for a configuration examples.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.sylkserver = {
+      description = "Sylk server service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "networking.target" ];
+      serviceConfig = {
+        DynamicUser = true;
+        Environment = [
+          # Disable i/o buffering on Python
+          "PYTHONUNBUFFERED=yes"
+          "HOME=%S/sylkserver"
+        ];
+        ExecStart = ''
+          ${cfg.package}/bin/sylk-server \
+            --no-fork \
+            --runtime-dir=$RUNTIME_DIRECTORY \
+            --config-dir=${cfg.configDir}
+        '';
+        PrivateTmp = true;
+        Restart = "on-abnormal";
+        RuntimeDirectory = "sylkserver";
+        StateDirectory = "sylkserver";
+        WorkingDirectory = "%S/sylkserver";
+      };
+    };
+  };
+}
