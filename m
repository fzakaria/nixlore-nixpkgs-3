From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/buildkite-agent: remove obsolete config setting
Date: Sun, 18 Feb 2018 17:17:02 +0000
Message-ID: <35129.patch.8132b24cdfec@nixpkgs.nixlore.dev>
In-Reply-To: <35129@nixpkgs.nixlore.dev>
References: <35129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35129/commits/8132b24cdfec12f8fe869afe004b9d7b897df678
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions of buildkite-agent can find the bootstrap script
themselves.
---
 .../modules/services/continuous-integration/buildkite-agent.nix  | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index cc195d575c3f..6524abef8a48 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -220,7 +220,6 @@ in
             meta-data="${cfg.meta-data}"
             build-path="${cfg.dataDir}/builds"
             hooks-path="${cfg.hooksPath}"
-            bootstrap-script="${pkgs.buildkite-agent}/share/bootstrap.sh"
             ${cfg.extraConfig}
             EOF
           '';
