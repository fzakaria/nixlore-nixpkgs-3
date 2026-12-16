From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Upholds restarts traefik when it stops. During a switch-to-configuration that changes traefik.service (e.g. when updating traefik), the unit is stopped, then the new configuration is activated, then daemon-reload, then the new unit is started. Upholds restarts traefik from the still-loaded old unit between the stop and the daemon-reload, so the newly deployed unit never starts and traefik keeps running one generation behind until it is restarted manually.
Date: Wed, 16 Dec 2026 21:29:11 +0000
Message-ID: <603415.patch.c00b8fa59e24@nixpkgs.nixlore.dev>
In-Reply-To: <603415@nixpkgs.nixlore.dev>
References: <603415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603415/commits/c00b8fa59e24854b78453757dbeac3b1b7703f2c
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216212911.eMq5L5kz-CoFWSkIL-lKTj_QiM_rfdSgicSLd8c7VMs@z>

Upholds was load-bearing only because gerbil's first-boot self-restart was polkit-denied and failed the whole dependency chain. With that fixed, nothing needs it: traefik has Restart=on-failure for crash recovery and partOf=gerbil for restart propagation.

Fixes: #603354

Assisted-by: Zed AI agent (model zai-org/GLM-5.3)
---
 nixos/modules/services/networking/pangolin.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index bf80c9872fbe..2c1933ed2b1d 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -354,8 +354,6 @@ in
           requires = [ "pangolin.service" ];
           before = [ "traefik.service" ];
           requiredBy = [ "traefik.service" ];
-          # restarting gerbil restarts traefik
-          upholds = [ "traefik.service" ];
 
           # provide default to use correct port without envfile
           environment = {
