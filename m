From: "Thorsten Weber" <tw@360vier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba: add option reloadIfchanged
Date: Mon, 19 Aug 2019 09:05:15 +0000
Message-ID: <66889.patch.5b041c8005dd@nixpkgs.nixlore.dev>
In-Reply-To: <66889@nixpkgs.nixlore.dev>
References: <66889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66889/commits/5b041c8005dd1e39d1052dd914e94c37ad1e66ee
X-GitHub-Login: tw-360vier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps prevent client disconnects during configuration update.
---
 nixos/modules/services/network-filesystems/samba.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 69368441c62c..6e122f2c34a7 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -63,6 +63,7 @@ let
       };
 
       restartTriggers = [ configFile ];
+      reloadIfChanged = cfg.reloadIfChanged;
     };
 
 in
@@ -200,6 +201,15 @@ in
           };
       };
 
+      reloadIfChanged = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether samba's systemd units should be reloaded during a NixOS configuration switch if their definition has changed.
+          This prevents clients from being disconnected because samba is restarted during the configuration switch.
+        '';
+      };
+
     };
 
   };
