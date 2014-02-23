From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Restart nscd (if running) when interface comes up
Date: Sun, 23 Feb 2014 03:08:53 +0000
Message-ID: <1814.patch.2de5eaa4f677@nixpkgs.nixlore.dev>
In-Reply-To: <1814@nixpkgs.nixlore.dev>
References: <1814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1814/commits/2de5eaa4f67731ccf89e13d8aaa99714e1c18345
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index fd5ff5e44983..6a9eb8d89b25 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -70,6 +70,13 @@ let
     ${coreutils}/bin/rm -f $tmp $tmp.ns
   '';
 
+  nscdScript = writeScript "03nscd" ''
+    #!/bin/sh
+    if test "$2" = "up"; then
+      ${config.systemd.package}/bin/systemctl --quiet try-restart nscd.service
+    fi
+  '';
+
 in {
 
   ###### interface
@@ -136,6 +143,9 @@ in {
       { source = ipUpScript;
         target = "NetworkManager/dispatcher.d/01nixos-ip-up";
       }
+      { source = nscdScript;
+        target = "NetworkManager/dispatcher.d/03nscd";
+      }
       { source = configFile;
         target = "NetworkManager/NetworkManager.conf";
       }
