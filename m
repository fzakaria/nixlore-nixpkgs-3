From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum-personal-server: init at 0.2.0
Date: Tue, 14 Apr 2020 11:08:50 +0000
Message-ID: <85219.patch.3389ec2a01da@nixpkgs.nixlore.dev>
In-Reply-To: <85219@nixpkgs.nixlore.dev>
References: <85219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85219/commits/3389ec2a01da6cd6ed384d3de5f81a65c52656cd
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../networking/electrum-personal-server.nix   | 58 +++++++++++++++++++
 .../misc/electrum-personal-server/default.nix | 29 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/services/networking/electrum-personal-server.nix
 create mode 100644 pkgs/applications/misc/electrum-personal-server/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c3d2bb85809e..080045ad1848 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -602,6 +602,7 @@
   ./services/networking/dnsdist.nix
   ./services/networking/dnsmasq.nix
   ./services/networking/ejabberd.nix
+  ./services/networking/electrum-personal-server.nix
   ./services/networking/epmd.nix
   ./services/networking/eternal-terminal.nix
   ./services/networking/fakeroute.nix
diff --git a/nixos/modules/services/networking/electrum-personal-server.nix b/nixos/modules/services/networking/electrum-personal-server.nix
new file mode 100644
index 000000000000..59458d89928d
--- /dev/null
+++ b/nixos/modules/services/networking/electrum-personal-server.nix
@@ -0,0 +1,58 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let cfg = config.services.electrum-personal-server;
+in {
+  options = {
+
+    services.electrum-personal-server = {
+      enable = mkEnableOption "Enable the Electrum Personal Server as a systemd user service. Requires services.bitcoind";
+
+      configFile = mkOption {
+        type = types.str;
+        default = "\$HOME/.config/electrum-personal-server/config.ini";
+        example = "\$HOME/.config/electrum-personal-server/config.ini";
+        description = "The user-specific configuration file path.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.electrum-personal-server;
+        defaultText = "pkgs.electrum-personal-server";
+        description = "The package providing the Electrum Personal Server.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    assertions = [
+      { assertion = (config.services.bitcoind.enable == true);
+        message = "To use Electrum Personal Server you must enable (and configure) Bitcoin Core with services.bitcoind.enable.";
+      }
+    ];
+
+    systemd.user.services.electrum-personal-server = {
+      description = "Electrum Personal Server";
+      after = [ "bitcoind.service" "graphical-session.target" ];
+      wantedBy = [ "graphical-session.target" ];
+      serviceConfig = {
+        Restart = "on-failure";
+        RestartSec = 60;
+
+        ExecStart = pkgs.writeScript "electrum-personal-server-execstart" ''
+          #!/bin/sh
+          ${cfg.package}/bin/electrum-personal-server ${cfg.configFile}
+        '';
+
+        # If the user doesn't have an Electrum Personal Server configuration,
+        # don't bother running the service.
+        ExecCondition = pkgs.writeScript "electrum-personal-server-execcondition" ''
+          #!/bin/sh
+          stat ${cfg.configFile}
+        '';
+      };
+    };
+  };
+}
diff --git a/pkgs/applications/misc/electrum-personal-server/default.nix b/pkgs/applications/misc/electrum-personal-server/default.nix
new file mode 100644
index 000000000000..f7883c501b7f
--- /dev/null
+++ b/pkgs/applications/misc/electrum-personal-server/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, python3, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "electrum-personal-server";
+  version = "0.2.0";
+  doCheck = false;
+
+  src = fetchFromGitHub {
+    owner = "chris-belcher";
+    repo = "electrum-personal-server";
+    rev = "eps-v${version}";
+    sha256 = "0ysb0jhklv8m2bvkzm0w939vjdvwmc7zn53rai7yilvragzaq2w6";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ wheel pytestrunner setuptools ];
+
+  meta = with stdenv.lib; {
+    description = "An lightweight, single-user implementation of the Electrum server protocol";
+    longDescription = ''
+      Electrum Personal Server aims to make using Electrum bitcoin wallet 
+      more secure and more private. It makes it easy to connect your 
+      Electrum wallet to your own full node.
+    '';
+    homepage = "https://github.com/chris-belcher/electrum-personal-server";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ emmanuelrosa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aeaad312802..2705d154b1df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19029,6 +19029,8 @@ in
 
   electrum-ltc = callPackage ../applications/misc/electrum/ltc.nix { };
 
+  electrum-personal-server = callPackage ../applications/misc/electrum-personal-server { };
+
   elementary-planner = callPackage ../applications/office/elementary-planner { };
 
   elinks = callPackage ../applications/networking/browsers/elinks { };
