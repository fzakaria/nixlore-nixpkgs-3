From: "James Baird" <james@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] Auto-assign grafana uid
Date: Thu, 25 Jun 2015 03:50:53 +0000
Message-ID: <8495.patch.fc2033b9a250@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/fc2033b9a2507383b67166ae8f58867fb402e4c9
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index ef0cc68a5355..cd8775082d85 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -326,7 +326,6 @@ in {
     };
 
     users.extraUsers.grafana = {
-      uid = config.ids.uids.grafana;
       description = "Grafana user";
       home = cfg.dataDir;
       createHome = true;
