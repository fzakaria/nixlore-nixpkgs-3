From: "Sean Haugh" <sean@lfo.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnsmasq: add an option to log DNS queries
Date: Tue, 10 Sep 2019 16:29:30 +0000
Message-ID: <68431.patch.7bbecd0e19f1@nixpkgs.nixlore.dev>
In-Reply-To: <68431@nixpkgs.nixlore.dev>
References: <68431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68431/commits/7bbecd0e19f1d0db062e92a02ef31030c20c6b9f
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnsmasq.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 714a5903bff1..2ccb3d8ffae9 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -72,6 +72,13 @@ in
         '';
       };
 
+      logQueries = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to log the results of DNS queries handled by dnsmasq.
+        '';
+      };
     };
 
   };
@@ -116,7 +123,8 @@ in
         serviceConfig = {
           Type = "dbus";
           BusName = "uk.org.thekelleys.dnsmasq";
-          ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${dnsmasqConf}";
+          ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${dnsmasqConf}"
+            + optionalString cfg.logQueries " -q";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           PrivateTmp = true;
           ProtectSystem = true;
