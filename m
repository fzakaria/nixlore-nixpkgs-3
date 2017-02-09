From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] Finer-grained firewall: allow specific hosts, allow to disable the ssh "allow all"
Date: Thu, 09 Feb 2017 09:59:07 +0000
Message-ID: <22586.patch.77ee320e051c@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586/commits/77ee320e051ce490408bda14fb808486be02c92d
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/firewall.nix  | 31 +++++++++++++++++++
 .../modules/services/networking/ssh/sshd.nix  | 12 ++++++-
 2 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 243cd04c96c2..c55d2d1ead45 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -177,6 +177,21 @@ let
       ) cfg.allowedUDPPortRanges
     }
 
+    # Accept packets on the extra allowed host+port combination.
+    ${concatMapStrings (allowed:
+      if (allowed.useIPv4 || allowed.usedIPv6) then (
+        (if allowed.useIPv4 then (
+           if allowed.useIPv6 then ("ip46tables -A nixos-fw ") else ("iptables -A nixos-fw ")
+        ) else (
+           "ip6tables -A nixos-fw "
+        ))
+        + (if (allowed.source != "") then (" --source " + allowed.source) else "")
+        + (if (allowed.protocol != "") then (" -p " + allowed.protocol) else "")
+        + (if (allowed.dport != 0) then (" --dport " + toString allowed.dport) else "")
+        + " -j nixos-fw-accept\n"
+      ) else "") cfg.extraAllowed
+    }
+
     # Accept IPv4 multicast.  Not a big security risk since
     # probably nobody is listening anyway.
     #iptables -A nixos-fw -d 224.0.0.0/4 -j nixos-fw-accept
@@ -493,6 +508,22 @@ in
         '';
     };
 
+    networking.firewall.extraAllowed = mkOption {
+      type = types.listOf (types.submodule { options = {
+           source = mkOption { type = types.string; default = ""; example = "example.com"; description = "Source of the packets"; };
+           protocol = mkOption { type = types.enum ["tcp" "udp" "icmp"]; default = ""; example = "tcp"; description = "Protocol used."; };
+           dport = mkOption { type = types.int; default = 0; example = 22; description = "Destination port of the packet."; };
+           useIPv4 = mkOption { type = types.bool; default = true; description = "Use the IPv4 address of this host."; };
+           useIPv6 = mkOption { type = types.bool; default = true; description = "Use the IPv6 address of this host."; };
+      };});
+      default = [];
+      example = [ { source = "example.com"; protocol = "tcp"; dport = 22; } ];
+      description =
+        ''
+          Additional exceptions in the firewall.
+        '';
+    };
+
   };
 
 
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 80659f19c597..e3a651440220 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -128,6 +128,16 @@ in
         '';
       };
 
+      firewallOpenPorts = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Specifies whether the ports the SSH daemon listens on must
+          be enabled in the firewall. Remember to open at least some
+          of them.
+        '';
+      };
+
       listenAddresses = mkOption {
         type = with types; listOf (submodule {
           options = {
@@ -308,7 +318,7 @@ in
 
       };
 
-    networking.firewall.allowedTCPPorts = cfg.ports;
+    networking.firewall.allowedTCPPorts = if cfg.firewallOpenPorts then cfg.ports else [];
 
     security.pam.services.sshd =
       { startSession = true;
