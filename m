From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/compy: init
Date: Tue, 22 May 2018 20:53:00 +0000
Message-ID: <40939.patch.541acd3a8268@nixpkgs.nixlore.dev>
In-Reply-To: <40939@nixpkgs.nixlore.dev>
References: <40939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40939/commits/541acd3a826811487166d0e6978fe5f6644b33d6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/compy.nix | 115 ++++++++++++++++++++
 2 files changed, 116 insertions(+)
 create mode 100644 nixos/modules/services/networking/compy.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d5cfd87520c5..703174a72a11 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -460,6 +460,7 @@
   ./services/networking/chrony.nix
   ./services/networking/cjdns.nix
   ./services/networking/cntlm.nix
+  ./services/networking/compy.nix
   ./services/networking/connman.nix
   ./services/networking/consul.nix
   ./services/networking/coturn.nix
diff --git a/nixos/modules/services/networking/compy.nix b/nixos/modules/services/networking/compy.nix
new file mode 100644
index 000000000000..fbf6cbed921d
--- /dev/null
+++ b/nixos/modules/services/networking/compy.nix
@@ -0,0 +1,115 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.compy;
+  toString = x: if x == false then "0" else builtins.toString x;
+in {
+  options = {
+    services.compy = {
+      enable = mkEnableOption "Compy the HTTP/HTTPS compression proxy.";
+      user = mkOption {
+        type = types.string;
+        default = "compy";
+        description = "User account under which compy runs.";
+      };
+      group = mkOption {
+        type = types.string;
+        default = "compy";
+        description = "Group account under which compy runs.";
+      };
+
+      host = mkOption {
+        type = types.string;
+        default = ":9999";
+        description = "host:port";
+      };
+      cert = mkOption {
+        type = types.string;
+        default = "";
+        description = "proxy cert path.";
+      };
+      key = mkOption {
+        type = types.string;
+        default = "";
+        description = "proxy cert key path.";
+      };
+      ca = mkOption {
+        type = types.string;
+        default = "";
+        description = "CA path.";
+      };
+      cakey = mkOption {
+        type = types.string;
+        default = "";
+        description = "CA key path.";
+      };
+      login = mkOption {
+        type = types.string;
+        default = "";
+        description = "proxy user name.";
+      };
+      passwordFile = mkOption {
+        type = types.str;
+        default = "";
+        description = "File that containts password";
+      };
+      brotli = mkOption {
+        type = types.int;
+        default = 6;
+        description = "Brotli compression level (0-11).";
+      };
+      jpeg = mkOption {
+        type = types.int;
+        default = 50;
+        description = "jpeg quality (1-100, 0 to disable).";
+      };
+      gif = mkOption {
+        type = types.bool;
+        default = true;
+        description = "transcode gifs into static images.";
+      };
+      gzip = mkOption {
+        type = types.int;
+        default = 6;
+        description = "gzip compression level (0-9).";
+      };
+      png = mkOption {
+        type = types.bool;
+        default = true;
+        description = "transcode png.";
+      };
+      minify = mkOption {
+        type = types.bool;
+        default = false;
+        description = "minify css/html/js - WARNING: tends to break the web.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.extraUsers = optionalAttrs (cfg.user == "compy") {
+      compy = {
+        description = "Compy user";
+        inherit (cfg) group;
+      };
+    };
+    users.extraGroups = optionalAttrs (cfg.group == "compy") {
+      compy = {};
+    };
+
+    systemd.services.compy = {
+      description = "HTTP/HTTPS compression proxy";
+      after = [ "network.target" "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target" ];
+      script = "${pkgs.compy}/bin/compy -host=${cfg.host} -cert=${cfg.cert} -key=${cfg.key} -ca=${cfg.ca} -cakey=${cfg.cakey} -user=${cfg.login} -pass=${optionalString (cfg.passwordFile != "") "$(cat \"${cfg.passwordFile}\")"} -brotli=${toString cfg.brotli} -jpeg=${toString cfg.jpeg} -gif=${toString cfg.gif} -gzip=${toString cfg.gzip} -png=${toString cfg.png} -minify=${toString cfg.minify}";
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ gnidorah ];
+}
