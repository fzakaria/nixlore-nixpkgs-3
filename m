From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] changed from forking to simple as recommended by @aszlig
Date: Sun, 26 Aug 2018 01:14:46 +0000
Message-ID: <45638.patch.9b12db692854@nixpkgs.nixlore.dev>
In-Reply-To: <45638@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638/commits/9b12db6928543dd33a02e7964e82e2291c48a3f0
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/incron.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
index cac93ad47127..1789fd9f2051 100644
--- a/nixos/modules/services/monitoring/incron.nix
+++ b/nixos/modules/services/monitoring/incron.nix
@@ -89,10 +89,9 @@ in
       description = "File System Events Scheduler";
       wantedBy = [ "multi-user.target" ];
       path = cfg.extraPackages;
-      serviceConfig.Type = "forking";
       serviceConfig.PIDFile = "/run/incrond.pid";
       serviceConfig.ExecStartPre = "${pkgs.coreutils}/bin/mkdir -m 710 -p /var/spool/incron";
-      serviceConfig.ExecStart = "${pkgs.incron}/bin/incrond";
+      serviceConfig.ExecStart = "${pkgs.incron}/bin/incrond --foreground";
     };
   };
 
