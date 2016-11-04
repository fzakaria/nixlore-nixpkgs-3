From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjdns: tightened permissions via systemd, added caps
Date: Fri, 04 Nov 2016 15:23:40 +0000
Message-ID: <20158.patch.ca52e3293721@nixpkgs.nixlore.dev>
In-Reply-To: <20158@nixpkgs.nixlore.dev>
References: <20158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20158/commits/ca52e3293721146fbfe37aa3af3a8aa03316eeac
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cjdns.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index b293cba737a1..b5e197ad5758 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -245,7 +245,10 @@ in
       serviceConfig = {
         Type = "forking";
         Restart = "on-failure";
-
+        CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_RAW";
+        AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_RAW"; 
+        ProtectSystem = "full";
+        MemoryDenyWriteExecute = true;        
         ProtectHome = true;
         PrivateTmp = true;
       };
