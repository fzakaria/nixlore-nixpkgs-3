From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/buildkite-agent: add a default value for name option
Date: Sun, 18 Feb 2018 17:17:03 +0000
Message-ID: <35129.patch.21e9a3eb6fe8@nixpkgs.nixlore.dev>
In-Reply-To: <35129@nixpkgs.nixlore.dev>
References: <35129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35129/commits/21e9a3eb6fe8256019c4e0d6d4ff04d9348acb25
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the default name value from:
https://buildkite.com/docs/agent/configuration
---
 .../modules/services/continuous-integration/buildkite-agent.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 6524abef8a48..039567eb6051 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -68,6 +68,7 @@ in
 
       name = mkOption {
         type = types.str;
+        default = "%hostname-%n";
         description = ''
           The name of the agent.
         '';
