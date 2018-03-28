From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/monit: reload monit if config changes
Date: Wed, 28 Mar 2018 21:59:24 +0000
Message-ID: <38019.patch.cf9bfbdb398e@nixpkgs.nixlore.dev>
In-Reply-To: <38019@nixpkgs.nixlore.dev>
References: <38019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38019/commits/cf9bfbdb398e8816067f3a40ac150c383d41a42f
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if monit.config changes, the monit service would not
reload it. This commit adds a systemd path and unit to check for
changes and reload if the config file changes.
---
 nixos/modules/services/monitoring/monit.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/monitoring/monit.nix b/nixos/modules/services/monitoring/monit.nix
index 71f50cc0f19d..d07d9d5350c5 100644
--- a/nixos/modules/services/monitoring/monit.nix
+++ b/nixos/modules/services/monitoring/monit.nix
@@ -49,5 +49,21 @@ in
         Restart = "always";
       };
     };
+
+    systemd.services.monit-reload = {
+      description = "Reload monit";
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${pkgs.systemd}/bin/systemctl reload monit";
+      };
+    };
+
+    systemd.paths.monit-reload = {
+      pathConfig = {
+        PathChanged = "/etc/monitrc";
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+
   };
 }
