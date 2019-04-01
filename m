From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shadowsocks-libev: enable firewall ports
Date: Mon, 01 Apr 2019 05:15:32 +0000
Message-ID: <58649.patch.53bf071db544@nixpkgs.nixlore.dev>
In-Reply-To: <58649@nixpkgs.nixlore.dev>
References: <58649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58649/commits/53bf071db5441f3f7bd2ef77951b42e6a0696ca1
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/shadowsocks.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
index fe6d65a5f963..db9c2e62d2ba 100644
--- a/nixos/modules/services/networking/shadowsocks.nix
+++ b/nixos/modules/services/networking/shadowsocks.nix
@@ -95,6 +95,10 @@ in
         message = "Cannot use both password and passwordFile for shadowsocks-libev";
       };
 
+    networking.firewall.allowedTCPPorts = mkIf (cfg.mode == "tcp_and_udp" || cfg.mode == "tcp_only") [ cfg.port ];
+
+    networking.firewall.allowedUDPPorts = mkIf (cfg.mode == "tcp_and_udp" || cfg.mode == "udp_only") [ cfg.port ];
+
     systemd.services.shadowsocks-libev = {
       description = "shadowsocks-libev Daemon";
       after = [ "network.target" ];
