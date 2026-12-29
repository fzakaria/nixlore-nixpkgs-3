From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pumpkin: fix start limit settings
Date: Tue, 29 Dec 2026 16:49:41 +0000
Message-ID: <609007.patch.72195e39126f@nixpkgs.nixlore.dev>
In-Reply-To: <609007@nixpkgs.nixlore.dev>
References: <609007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609007/commits/72195e39126f7fc1305fdef700712b1126696ecb
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/games/pumpkin.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
index 115ef8a3ca8e..625e313c6c25 100644
--- a/nixos/modules/services/games/pumpkin.nix
+++ b/nixos/modules/services/games/pumpkin.nix
@@ -857,6 +857,9 @@ in
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
 
+      startLimitIntervalSec = 120;
+      startLimitBurst = 5;
+
       preStart = ''
         install -m600 ${configFile} "${cfg.dataDir}/pumpkin.toml"
       ''
@@ -889,8 +892,6 @@ in
             ) "velocity-secret:${cfg.settings.networking.proxy.velocity.secretFile}";
           Restart = "on-failure";
           RestartSec = 5;
-          StartLimitIntervalSec = 120;
-          StartLimitBurst = 5;
           TimeoutStopSec = 120;
           LimitNOFILE = 65536;
 
