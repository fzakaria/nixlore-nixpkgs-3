From: "aske" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp service: add restart on config change
Date: Sun, 03 Jul 2016 19:56:01 +0000
Message-ID: <16681.patch.1ea9d71e08f0@nixpkgs.nixlore.dev>
In-Reply-To: <16681@nixpkgs.nixlore.dev>
References: <16681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16681/commits/1ea9d71e08f050ca58d280a841a068e927cb0009
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tlp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index 6427c5be6818..99830f27cd4a 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -61,6 +61,7 @@ in
         after = [ "multi-user.target" ];
         wantedBy = [ "multi-user.target" ];
         before = [ "shutdown.target" ];
+        restartTriggers = [ confFile ];
 
         serviceConfig = {
           Type = "oneshot";
