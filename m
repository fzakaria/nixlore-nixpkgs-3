From: "Rvfg" <i@rvf6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] nixos/telegraf: set service type to notify
Date: Sun, 22 Nov 2026 08:01:49 +0000
Message-ID: <591631.patch.0454d9e9dadf@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/0454d9e9dadf3bbf84ed00b5296f6fca8a83091b
X-GitHub-Login: ibizaman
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
