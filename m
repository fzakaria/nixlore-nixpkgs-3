From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] buildkite-agents: fix user names
Date: Thu, 21 Feb 2019 16:07:16 +0000
Message-ID: <56157.patch.fbcf9d9509b5@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/fbcf9d9509b5808f28d3f8470e99d97de0e37cbd
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/buildkite-agents.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index c5f5ffe6f250..9422a7d0c064 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -227,7 +227,7 @@ in {
 
   config.users.users = mapAgents (name: cfg: {
     "${cfg.fullName}" =
-      { name = "buildkite-agent";
+      { name = cfg.fullName;
         home = cfg.dataDir;
         createHome = true;
         description = "Buildkite agent user";
