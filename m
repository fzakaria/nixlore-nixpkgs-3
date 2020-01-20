From: "Florian" <flo@halbmastwurf.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airsonic: enable nginx.recommendedProxySettings with virtualHost
Date: Mon, 20 Jan 2020 20:01:05 +0000
Message-ID: <78129.patch.519d4f8e3326@nixpkgs.nixlore.dev>
In-Reply-To: <78129@nixpkgs.nixlore.dev>
References: <78129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78129/commits/519d4f8e33261df1e785c25877a437c52d6df5b5
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes music playback when using the `services.airsonic.virtualHost`
option.
---
 nixos/modules/services/misc/airsonic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
index c296e048cea4..5cc2ff7f4bd1 100644
--- a/nixos/modules/services/misc/airsonic.nix
+++ b/nixos/modules/services/misc/airsonic.nix
@@ -138,6 +138,7 @@ in {
 
     services.nginx = mkIf (cfg.virtualHost != null) {
       enable = true;
+      recommendedProxySettings = true;
       virtualHosts.${cfg.virtualHost} = {
         locations.${cfg.contextPath}.proxyPass = "http://${cfg.listenAddress}:${toString cfg.port}";
       };
