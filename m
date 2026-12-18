From: "Rvfg" <i@rvf6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/telegraf: set service type to notify
Date: Fri, 18 Dec 2026 07:42:36 +0000
Message-ID: <604089.patch.0454d9e9dadf@nixpkgs.nixlore.dev>
In-Reply-To: <604089@nixpkgs.nixlore.dev>
References: <604089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604089/commits/0454d9e9dadf3bbf84ed00b5296f6fca8a83091b
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/telegraf.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/telegraf.nix b/nixos/modules/services/monitoring/telegraf.nix
index 8ad6830f2a60..e70f9759d118 100644
--- a/nixos/modules/services/monitoring/telegraf.nix
+++ b/nixos/modules/services/monitoring/telegraf.nix
@@ -88,6 +88,7 @@ in
           User = "telegraf";
           Group = "telegraf";
           Restart = "on-failure";
+          Type = "notify";
           # for ping probes
           AmbientCapabilities = [ "CAP_NET_RAW" ];
         };
