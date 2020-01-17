From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/buildkite-agent: tweak TimeoutStopSec and KillMode
Date: Fri, 17 Jan 2020 16:21:43 +0000
Message-ID: <77950.patch.99d0f4c38064@nixpkgs.nixlore.dev>
In-Reply-To: <77950@nixpkgs.nixlore.dev>
References: <77950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77950/commits/99d0f4c38064841dcc3a188667099e491ebc9932
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves behaviour when the service is being stopped.
---
 .../services/continuous-integration/buildkite-agent.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index ca31865b9c29..3da1e5e79e21 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -228,6 +228,9 @@ in
             RestartSec = 5;
             Restart = "on-failure";
             TimeoutSec = 10;
+            # set a long timeout to give buildkite-agent a chance to finish current builds
+            TimeoutStopSec = "2 min";
+            KillMode = "mixed";
           };
       };
 
