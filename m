From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/firewall: add allowTemporaryPorts option
Date: Tue, 22 Dec 2026 13:52:26 +0000
Message-ID: <605987.patch.0c370633c025@nixpkgs.nixlore.dev>
In-Reply-To: <605987@nixpkgs.nixlore.dev>
References: <605987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605987/commits/0c370633c0254099255d59427f26f09d1cd165bf
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/firewall-iptables.nix |  2 +-
 .../services/networking/firewall-nftables.nix | 20 +++++++++++--------
 .../modules/services/networking/firewall.nix  | 11 ++++++++++
 3 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
index 36b4cfc6f9b7..dd3db8bea36b 100644
--- a/nixos/modules/services/networking/firewall-iptables.nix
+++ b/nixos/modules/services/networking/firewall-iptables.nix
@@ -332,7 +332,7 @@ in
 
     networking.firewall.checkReversePath = lib.mkIf (!kernelHasRPFilter) (lib.mkDefault false);
 
-    environment.systemPackages = [ pkgs.nixos-firewall-tool ];
+    environment.systemPackages = lib.optional cfg.allowTemporaryPorts pkgs.nixos-firewall-tool;
 
     systemd.services.firewall = {
       description = "Firewall";
diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index 093160e78dbf..8651f81f9ed0 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -79,16 +79,18 @@ in
       }
     ];
 
-    environment.systemPackages = [ pkgs.nixos-firewall-tool ];
+    environment.systemPackages = lib.optional cfg.allowTemporaryPorts pkgs.nixos-firewall-tool;
 
     networking.nftables.tables."nixos-fw".family = "inet";
     networking.nftables.tables."nixos-fw".content = ''
-      set temp-ports {
-        comment "Temporarily opened ports"
-        type inet_proto . inet_service
-        flags interval
-        auto-merge
-      }
+      ${lib.optionalString cfg.allowTemporaryPorts ''
+        set temp-ports {
+          comment "Temporarily opened ports"
+          type inet_proto . inet_service
+          flags interval
+          auto-merge
+        }
+      ''}
 
       ${lib.optionalString (cfg.checkReversePath != false) ''
         chain rpfilter {
@@ -165,7 +167,9 @@ in
           ) cfg.allInterfaces
         )}
 
-        meta l4proto . th dport @temp-ports accept
+        ${lib.optionalString cfg.allowTemporaryPorts ''
+          meta l4proto . th dport @temp-ports accept
+        ''}
 
         ${lib.optionalString cfg.allowPing ''
           icmp type echo-request ${
diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 4226e005c2fe..6c97cef07fb0 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -198,6 +198,17 @@ in
         '';
       };
 
+      allowTemporaryPorts = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to support temporarily opening firewall ports at runtime
+          using {command}`nixos-firewall-tool`.
+
+          This option only works with the iptables and nftables based firewalls.
+        '';
+      };
+
       checkReversePath = lib.mkOption {
         type = lib.types.either lib.types.bool (
           lib.types.enum [
