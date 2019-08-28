From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnsmasq: Make unexpected resolvconf integration separately opt-in
Date: Wed, 28 Aug 2019 01:41:58 +0000
Message-ID: <67598.patch.09f37c098c05@nixpkgs.nixlore.dev>
In-Reply-To: <67598@nixpkgs.nixlore.dev>
References: <67598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67598/commits/09f37c098c052c9acd4d71286c216ba25c0e2ba9
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnsmasq.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index 4886654e8c03..d79db4761d47 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -62,6 +62,15 @@ in
         '';
       };
 
+      useResolvConfUpstreams = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether dnsmasq should include as upstream servers the DNS servers
+          provided by resolvconf (which are typically determined via DHCP).
+        '';
+      };
+
       alwaysKeepRunning = mkOption {
         type = types.bool;
         default = false;
@@ -129,8 +138,8 @@ in
 
     services.dnsmasq.settings = {
       dhcp-leasefile = mkDefault "${stateDir}/dnsmasq.leases";
-      conf-file = mkDefault (optional cfg.resolveLocalQueries "/etc/dnsmasq-conf.conf");
-      resolv-file = mkDefault (optional cfg.resolveLocalQueries "/etc/dnsmasq-resolv.conf");
+      conf-file = mkDefault (optional cfg.useResolvConfUpstreams "/etc/dnsmasq-conf.conf");
+      resolv-file = mkDefault (optional cfg.useResolvConfUpstreams "/etc/dnsmasq-resolv.conf");
     };
 
     networking.nameservers =
@@ -145,10 +154,10 @@ in
     };
     users.groups.dnsmasq = {};
 
-    networking.resolvconf = mkIf cfg.resolveLocalQueries {
-      useLocalResolver = mkDefault true;
+    networking.resolvconf = {
+      useLocalResolver = mkIf cfg.resolveLocalQueries (mkDefault true);
 
-      extraConfig = ''
+      extraConfig = mkIf cfg.useResolvConfUpstreams ''
         dnsmasq_conf=/etc/dnsmasq-conf.conf
         dnsmasq_resolv=/etc/dnsmasq-resolv.conf
       '';
