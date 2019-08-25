From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/36] environment.etc change type: xen-dom0.nix
Date: Sun, 25 Aug 2019 18:40:35 +0000
Message-ID: <67458.patch.502b5065e89d@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/502b5065e89da22c13e34c1972f5e9bd843cd211
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/xen-dom0.nix | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 70e575b6c0d2..b8829eebd7aa 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -227,27 +227,16 @@ in
       ];
 
 
-    environment.etc =
-      [ { source = "${cfg.package}/etc/xen/xl.conf";
-          target = "xen/xl.conf";
-        }
-        { source = "${cfg.package}/etc/xen/scripts";
-          target = "xen/scripts";
-        }
-        { text = ''
+    environment.etc = {
+      "xen/xl.conf".source = "${cfg.package}/etc/xen/xl.conf";
+      "xen/scripts".source = "${cfg.package}/etc/xen/scripts";
+      "default/xendomains".text = ''
             source ${cfg.package}/etc/default/xendomains
 
             ${cfg.domains.extraConfig}
           '';
-          target = "default/xendomains";
-        }
-      ]
-      ++ lib.optionals (builtins.compareVersions cfg.package.version "4.10" >= 0) [
-        # in V 4.10 oxenstored requires /etc/xen/oxenstored.conf to start
-        { source = "${cfg.package}/etc/xen/oxenstored.conf";
-          target = "xen/oxenstored.conf";
-        }
-      ];
+      "xen/oxenstored.conf".source = mkIf (builtins.compareVersions cfg.package.version "4.10" >= 0) "${cfg.package}/etc/xen/oxenstored.conf";  # in V 4.10 oxenstored requires /etc/xen/oxenstored.conf to start
+    };
 
     # Xen provides udev rules.
     services.udev.packages = [ cfg.package ];
