From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] buildkite-agents: user specific username
Date: Thu, 21 Feb 2019 16:07:14 +0000
Message-ID: <56157.patch.13b90db57a3c@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/13b90db57a3c42100b5e41ff2f57544d3975e3aa
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/buildkite-agents.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 7fdc0e2421f1..166b7789a4d7 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -276,7 +276,7 @@ in {
 
         serviceConfig =
           { ExecStart = "${cfg.package}/bin/buildkite-agent start --config ${cfg.dataDir}/buildkite-agent.cfg";
-            User = "buildkite-agent";
+            User = cfg.fullName;
             RestartSec = 5;
             Restart = "on-failure";
             TimeoutSec = 10;
