From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud: add an openFirewall boolean
Date: Mon, 12 Nov 2018 05:53:32 +0000
Message-ID: <50256.patch.9ba26d2f4f6a@nixpkgs.nixlore.dev>
In-Reply-To: <50256@nixpkgs.nixlore.dev>
References: <50256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50256/commits/9ba26d2f4f6ae1c0b63dd81a0373e274d8db375c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...similarly to sshd module.
---
 nixos/modules/services/web-apps/nextcloud.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index c7e97bbeba9a..f3590773376e 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -50,6 +50,13 @@ in {
       default = false;
       description = "Enable if there is a TLS terminating proxy in front of nextcloud.";
     };
+    openFirewall = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to automatically open the specified ports in the firewall.
+      '';
+    };
 
     maxUploadSize = mkOption {
       default = "512M";
@@ -256,6 +263,10 @@ in {
       ];
     }
 
+    {
+      networking.firewall.allowedTCPPorts = if cfg.openFirewall then [ 80 443 ] else [];
+    }
+
     { systemd.timers."nextcloud-cron" = {
         wantedBy = [ "timers.target" ];
         timerConfig.OnBootSec = "5m";
