From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] znc: open firewall with configured port
Date: Sun, 10 Sep 2017 03:34:35 +0000
Message-ID: <29171.patch.83d89e9b22c6@nixpkgs.nixlore.dev>
In-Reply-To: <29171@nixpkgs.nixlore.dev>
References: <29171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29171/commits/83d89e9b22c631fb71c689321ff3a2d1a2571029
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration doesn't currently open the configured port, which is
less convenient than opening it.
---
 nixos/modules/services/networking/znc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
index 2b9867ade10d..2b4ca4a5fe52 100644
--- a/nixos/modules/services/networking/znc.nix
+++ b/nixos/modules/services/networking/znc.nix
@@ -350,6 +350,8 @@ in
 
   config = mkIf cfg.enable {
 
+    networking.firewall.allowedTCPPorts = [ cfg.port ];
+
     systemd.services.znc = {
       description = "ZNC Server";
       wantedBy = [ "multi-user.target" ];
