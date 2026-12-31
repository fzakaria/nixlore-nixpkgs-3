From: "pchabros" <pawel.chabros@yahoo.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rstudio-server: `openFirewall` option added
Date: Thu, 31 Dec 2026 10:40:56 +0000
Message-ID: <609778.patch.baf4d18d3572@nixpkgs.nixlore.dev>
In-Reply-To: <609778@nixpkgs.nixlore.dev>
References: <609778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609778/commits/baf4d18d3572b880995d3913b5da04b5db28e8bc
X-GitHub-Login: pchabros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/rstudio-server/default.nix       |  7 +++++++
 nixos/tests/rstudio-server.nix                   | 16 ++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/nixos/modules/services/development/rstudio-server/default.nix b/nixos/modules/services/development/rstudio-server/default.nix
index 9876d5b87c1f..c0e840c79000 100644
--- a/nixos/modules/services/development/rstudio-server/default.nix
+++ b/nixos/modules/services/development/rstudio-server/default.nix
@@ -52,6 +52,12 @@ in
       '';
     };
 
+    openFirewall = lib.mkOption {
+      description = "Open port in the firewall for RStudio server.";
+      default = false;
+      type = lib.types.bool;
+    };
+
     package = lib.mkPackageOption pkgs "rstudio-server" {
       example = "rstudioServerWrapper.override { packages = [ pkgs.rPackages.ggplot2 ]; }";
     };
@@ -112,5 +118,6 @@ in
       };
     };
 
+    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.listenPort;
   };
 }
diff --git a/nixos/tests/rstudio-server.nix b/nixos/tests/rstudio-server.nix
index c25707abff4d..ceae662980dc 100644
--- a/nixos/tests/rstudio-server.nix
+++ b/nixos/tests/rstudio-server.nix
@@ -37,6 +37,17 @@
     };
   };
 
+  nodes = {
+    openFirewallMachine = {
+      services.rstudio-server = {
+        enable = true;
+        listenAddr = "0.0.0.0";
+        openFirewall = true;
+      };
+    };
+    client = { };
+  };
+
   testScript = /* python */ ''
     machine.wait_for_unit("rstudio-server.service")
     machine.succeed("curl -f -vvv -s http://127.0.0.1:8787")
@@ -47,5 +58,10 @@
     customPortMachine.wait_for_unit("rstudio-server.service")
     customPortMachine.fail("curl -f -vvv -s http://127.0.0.1:8787")
     customPortMachine.succeed("curl -f -vvv -s http://127.0.0.1:8888")
+
+    openFirewallMachine.wait_for_unit("rstudio-server.service")
+    client.systemctl("start network-online.target")
+    client.wait_for_unit("network-online.target")
+    client.succeed("curl -f -vvv -s openFirewallMachine:8787")
   '';
 }
