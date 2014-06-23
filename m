From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/dnsmasq: Convert from upstart to systemd
Date: Mon, 23 Jun 2014 04:11:25 +0000
Message-ID: <3058.patch.7bda3c94b089@nixpkgs.nixlore.dev>
In-Reply-To: <3058@nixpkgs.nixlore.dev>
References: <3058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3058/commits/7bda3c94b089527c32893a2b949fb7febd66a2af
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnsmasq.nix | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index c95b89db8153..c8b0136da099 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -4,7 +4,6 @@ with lib;
 
 let
   cfg = config.services.dnsmasq;
-  dnsmasq = pkgs.dnsmasq;
 
   serversParam = concatMapStrings (s: "-S ${s} ") cfg.servers;
 
@@ -48,6 +47,14 @@ in
         '';
       };
 
+      package = mkOption {
+        type = types.package;
+        default = pkgs.dnsmasq;
+        description = ''
+          The dnsmasq package used as the daemon.
+        '';
+      };
+
     };
 
   };
@@ -64,14 +71,19 @@ in
       };
     };
 
-    jobs.dnsmasq =
+    systemd.services.dnsmasq =
       { description = "dnsmasq daemon";
 
-        startOn = "ip-up";
+        wantedBy = [ "multi-user.target" ];
 
-        daemonType = "daemon";
+        path = [ cfg.package ];
 
-        exec = "${dnsmasq}/bin/dnsmasq -R ${serversParam} -o -C ${dnsmasqConf}";
+        serviceConfig =
+          { ExecStart = "@${cfg.package}/bin/dnsmasq dnsmasq"
+              + " -R ${serversParam} -o -C ${dnsmasqConf}";
+            Restart = "always";
+            Type = "forking";
+          };
       };
 
   };
