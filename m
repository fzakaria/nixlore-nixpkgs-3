From: "The Admin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker module: add overlay to kernelModule if overlay is storage driver
Date: Sun, 03 Sep 2017 10:38:38 +0000
Message-ID: <28924.patch.f09b92947232@nixpkgs.nixlore.dev>
In-Reply-To: <28924@nixpkgs.nixlore.dev>
References: <28924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28924/commits/f09b929472329d3f2f89e2e9ae28e48e225d0c4b
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 5a8a0e27436f..f5ed2909ef97 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -170,7 +170,6 @@ in
         };
       };
 
-
       systemd.services.docker-prune = {
         description = "Prune docker resources";
 
@@ -185,6 +184,11 @@ in
 
         startAt = optional cfg.autoPrune.enable cfg.autoPrune.dates;
       };
+
+      boot.kernelModules =
+        (optional (
+          cfg.storageDriver == "overlay" || cfg.storageDriver == "overlay2"
+        ) "overlay");
     }
   ]);
 
