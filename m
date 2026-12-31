From: "pchabros" <pawel.chabros@yahoo.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rstudio-server: `listenPort` option added
Date: Thu, 31 Dec 2026 10:40:55 +0000
Message-ID: <609778.patch.e17b03b1346d@nixpkgs.nixlore.dev>
In-Reply-To: <609778@nixpkgs.nixlore.dev>
References: <609778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609778/commits/e17b03b1346dedc6407c1d2a4f5ad8f38822d649
X-GitHub-Login: pchabros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/development/rstudio-server/default.nix |  9 +++++++++
 nixos/tests/rstudio-server.nix                      | 13 ++++++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/rstudio-server/default.nix b/nixos/modules/services/development/rstudio-server/default.nix
index 901a9e49ba8b..9876d5b87c1f 100644
--- a/nixos/modules/services/development/rstudio-server/default.nix
+++ b/nixos/modules/services/development/rstudio-server/default.nix
@@ -11,6 +11,7 @@ let
   rserver-conf = pkgs.writeText "rserver.conf" ''
     server-working-dir=${cfg.serverWorkingDir}
     www-address=${cfg.listenAddr}
+    www-port=${toString cfg.listenPort}
     ${cfg.rserverExtraConfig}
   '';
 
@@ -43,6 +44,14 @@ in
       '';
     };
 
+    listenPort = lib.mkOption {
+      type = lib.types.port;
+      default = 8787;
+      description = ''
+        Port number to listen on (www-port in rserver.conf).
+      '';
+    };
+
     package = lib.mkPackageOption pkgs "rstudio-server" {
       example = "rstudioServerWrapper.override { packages = [ pkgs.rPackages.ggplot2 ]; }";
     };
diff --git a/nixos/tests/rstudio-server.nix b/nixos/tests/rstudio-server.nix
index 6ae0aa9db174..c25707abff4d 100644
--- a/nixos/tests/rstudio-server.nix
+++ b/nixos/tests/rstudio-server.nix
@@ -30,11 +30,22 @@
       };
     };
 
-  testScript = ''
+  nodes.customPortMachine = {
+    services.rstudio-server = {
+      enable = true;
+      listenPort = 8888;
+    };
+  };
+
+  testScript = /* python */ ''
     machine.wait_for_unit("rstudio-server.service")
     machine.succeed("curl -f -vvv -s http://127.0.0.1:8787")
 
     customPackageMachine.wait_for_unit("rstudio-server.service")
     customPackageMachine.succeed("curl -f -vvv -s http://127.0.0.1:8787")
+
+    customPortMachine.wait_for_unit("rstudio-server.service")
+    customPortMachine.fail("curl -f -vvv -s http://127.0.0.1:8787")
+    customPortMachine.succeed("curl -f -vvv -s http://127.0.0.1:8888")
   '';
 }
