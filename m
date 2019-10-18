From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cadvisor: don't enable docker
Date: Fri, 18 Oct 2019 10:50:11 +0000
Message-ID: <71329.patch.1ae39fff8309@nixpkgs.nixlore.dev>
In-Reply-To: <71329@nixpkgs.nixlore.dev>
References: <71329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71329/commits/1ae39fff83097252580272dd614963a63d534e0a
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cadvisor has usecases that don't involve docker, and it's entirely
unexpected for a monitoring service to enable docker.
---
 nixos/modules/services/monitoring/cadvisor.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/cadvisor.nix b/nixos/modules/services/monitoring/cadvisor.nix
index 695a8c42e85e..655a6934a266 100644
--- a/nixos/modules/services/monitoring/cadvisor.nix
+++ b/nixos/modules/services/monitoring/cadvisor.nix
@@ -135,7 +135,6 @@ in {
 
         serviceConfig.TimeoutStartSec=300;
       };
-      virtualisation.docker.enable = mkDefault true;
     })
   ];
 }
