From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/victorialogs: switch from systemd-journal-upload to alloy
Date: Tue, 29 Dec 2026 12:52:25 +0000
Message-ID: <608920.patch.65b6962749ef@nixpkgs.nixlore.dev>
In-Reply-To: <608920@nixpkgs.nixlore.dev>
References: <608920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608920/commits/65b6962749ef984c389c0619af993fe36f1ccc1e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-journal-upload is weird and not well maintained upstream.
---
 nixos/tests/victorialogs/local-write.nix      | 20 +++++++++++-----
 .../remote-write-with-vlagent.nix             | 24 ++++++++++++-------
 2 files changed, 29 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/victorialogs/local-write.nix b/nixos/tests/victorialogs/local-write.nix
index b8c8007b2ab2..3e5ee3a9f125 100644
--- a/nixos/tests/victorialogs/local-write.nix
+++ b/nixos/tests/victorialogs/local-write.nix
@@ -10,17 +10,25 @@
     {
       services.victorialogs.enable = true;
 
-      services.journald.upload = {
-        enable = true;
-        settings = {
-          Upload.URL = "http://localhost:9428/insert/journald";
-        };
-      };
+      services.alloy.enable = true;
+      environment.etc."alloy/config.alloy".text = /* hcl */ ''
+        loki.source.journal "default" {
+          forward_to = [loki.write.endpoint.receiver]
+        }
+
+        loki.write "endpoint" {
+          endpoint {
+            url = "http://localhost:9428/insert/loki/api/v1/push"
+          }
+        }
+      '';
+
       environment.systemPackages = [ pkgs.curl ];
     };
 
   testScript = ''
     machine.wait_for_unit("victorialogs.service")
+    machine.wait_for_unit("alloy.service")
 
     machine.succeed("echo 'meow' | systemd-cat -p info")
     machine.wait_until_succeeds("curl --fail http://localhost:9428/select/logsql/query -d 'query=\"meow\"' | grep meow")
diff --git a/nixos/tests/victorialogs/remote-write-with-vlagent.nix b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
index 43826cc0de02..757d1febe83c 100644
--- a/nixos/tests/victorialogs/remote-write-with-vlagent.nix
+++ b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
@@ -34,24 +34,30 @@ in
         };
       };
 
-      services.journald.upload = {
-        enable = true;
-        settings = {
-          Upload.URL = "http://localhost:9429/insert/journald";
-        };
-      };
-      environment.systemPackages = [ pkgs.curl ];
+      services.alloy.enable = true;
+      environment.etc."alloy/config.alloy".text = /* hcl */ ''
+        loki.source.journal "default" {
+          forward_to = [loki.write.endpoint.receiver]
+        }
+
+        loki.write "endpoint" {
+          endpoint {
+            url = "http://localhost:9429/insert/loki/api/v1/push"
+          }
+        }
+      '';
 
+      environment.systemPackages = [ pkgs.curl ];
     };
 
   testScript = ''
     server.wait_for_unit("victorialogs.service")
     server.wait_for_open_port(9428)
 
-    client.wait_for_unit("vlagent")
+    client.wait_for_unit("vlagent.service")
     client.wait_for_open_port(9429)
 
-    client.wait_for_unit("systemd-journal-upload")
+    client.wait_for_unit("alloy.service")
 
     client.succeed("echo 'meow' | systemd-cat -p info")
 
