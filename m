From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/../cjdns: needs TUN kernel module
Date: Sat, 29 Mar 2014 19:13:14 +0000
Message-ID: <2066.patch.7f26d7d0571e@nixpkgs.nixlore.dev>
In-Reply-To: <2066@nixpkgs.nixlore.dev>
References: <2066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2066/commits/7f26d7d0571e231d2c42fe207ba139526b96f2af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cjdns.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index 26ccf65ab7a1..60137952770f 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -170,6 +170,8 @@ in
 
   config = mkIf config.services.cjdns.enable {
 
+    boot.kernelModules = [ "tun" ];
+
     /*
     networking.firewall.allowedUDPPorts = mkIf (cfg.udp.bind.port != null) [
       cfg.udp.bind.port
