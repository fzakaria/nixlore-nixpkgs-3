From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pangolin: drop gerbil upholding traefik
Date: Wed, 16 Dec 2026 22:48:51 +0000
Message-ID: <603439.patch.a495804b0e87@nixpkgs.nixlore.dev>
In-Reply-To: <603439@nixpkgs.nixlore.dev>
References: <603439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603439/commits/a495804b0e874a92ac247a67f68f70ccd1472410
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upholds restarts traefik when it stops. During a switch-to-configuration that changes traefik.service (e.g.
when updating traefik), the unit is stopped, then the new configuration is activated, then daemon-reload, then
the new unit is started. Upholds restarts traefik from the still-loaded old unit between the stop and the
daemon-reload, so the newly deployed unit never starts and traefik keeps running one generation behind until
it is restarted manually.

Upholds was load-bearing only because gerbil's first-boot self-restart was polkit-denied and failed the whole
dependency chain. With that fixed, nothing needs it: traefik has Restart=on-failure for crash recovery and
partOf=gerbil for restart propagation.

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
