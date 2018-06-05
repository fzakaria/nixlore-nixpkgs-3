From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/docker-registry: allow running on ports < 1024
Date: Tue, 05 Jun 2018 09:30:30 +0000
Message-ID: <41478.patch.c4fd2b7318c7@nixpkgs.nixlore.dev>
In-Reply-To: <41478@nixpkgs.nixlore.dev>
References: <41478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41478/commits/c4fd2b7318c7e3cdaa2467ef0a9dfc2f6c34c6fa
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/docker-registry.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
index fe0a8e58de3d..f628da4ac4c0 100644
--- a/nixos/modules/services/misc/docker-registry.nix
+++ b/nixos/modules/services/misc/docker-registry.nix
@@ -120,6 +120,7 @@ in {
       serviceConfig = {
         User = "docker-registry";
         WorkingDirectory = cfg.storagePath;
+        AmbientCapabilities = mkIf (cfg.port < 1024) "cap_net_bind_service";
       };
     };
 
