From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update cjdns.nix
Date: Sat, 05 Nov 2016 08:21:28 +0000
Message-ID: <20177.patch.acb6661b8155@nixpkgs.nixlore.dev>
In-Reply-To: <20177@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177/commits/acb6661b8155590e9b15885f2729aefe52124cad
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cjdns.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index 9d62161c9d2b..5f4b2bcfbf7d 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -212,10 +212,8 @@ in
 
       script = 
         "
-          ${config.systemd.package}/bin/systemctl systemctl reset-failed cjdns.service
           ${config.systemd.package}/bin/systemctl restart cjdns.service
         ";
-      postStop = "${config.systemd.package}/bin/systemctl systemctl reset-failed cjdns-restart.service";
       serviceConfig = {
         StartLimitInterval = 0; 
         };
