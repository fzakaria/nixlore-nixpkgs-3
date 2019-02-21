From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] buildkite-agents: fix data dir permissions
Date: Thu, 21 Feb 2019 16:07:15 +0000
Message-ID: <56157.patch.4a2d8e37fbe5@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/4a2d8e37fbe5016af4eeee1986fbe8115761f2bf
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/buildkite-agents.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 166b7789a4d7..c5f5ffe6f250 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -271,7 +271,7 @@ in {
             ${cfg.extraConfig}
             EOF
             ${cfg.extraSetup}
-            chown -R buildkite-agent ${cfg.dataDir}
+            chown -R ${cfg.fullName} ${cfg.dataDir}
           '';
 
         serviceConfig =
