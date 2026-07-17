From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isponsorblocktv: StartLimitIntervalSec belongs in unitConfig
Date: Fri, 17 Jul 2026 19:49:15 +0000
Message-ID: <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
In-Reply-To: <543034@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034/commits/6f4d14e8ded59db8f387ed26b6451205cbfc6ae2
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/isponsorblocktv.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
index d92c9e88af67..9d612e398624 100644
--- a/nixos/modules/services/networking/isponsorblocktv.nix
+++ b/nixos/modules/services/networking/isponsorblocktv.nix
@@ -67,7 +67,10 @@ in
       wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      unitConfig.ConditionPathExists = "/var/lib/isponsorblocktv/config.json";
+      unitConfig = {
+        ConditionPathExists = "/var/lib/isponsorblocktv/config.json";
+        StartLimitIntervalSec = "120s";
+      };
 
       serviceConfig = {
         ExecStart = "${isponsorblocktv-pkg} --data /var/lib/isponsorblocktv";
@@ -80,7 +83,6 @@ in
         Restart = "always";
         RestartSec = "10s";
         StartLimitBurst = 5;
-        StartLimitIntervalSec = "120s";
 
         ProtectSystem = "strict";
         ProtectHome = true;
