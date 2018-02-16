From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildkite-agent service: remove obsolete config option
Date: Fri, 16 Feb 2018 11:45:00 +0000
Message-ID: <35034.patch.2b866b4559a7@nixpkgs.nixlore.dev>
In-Reply-To: <35034@nixpkgs.nixlore.dev>
References: <35034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35034/commits/2b866b4559a70db23679703124175efde13a2a22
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
index c2f00cf7ff6e..b47f69906358 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -109,7 +109,6 @@ in
             meta-data="${cfg.meta-data}"
             hooks-path="${toString cfg.hooksPath}"
             build-path="/var/lib/buildkite-agent/builds"
-            bootstrap-script="${pkgs.buildkite-agent}/share/bootstrap.sh"
             EOF
           '';
 
