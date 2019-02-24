From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeezelite: fix 'cfg' reference
Date: Sun, 24 Feb 2019 00:22:11 +0000
Message-ID: <56271.patch.8ce858310e9f@nixpkgs.nixlore.dev>
In-Reply-To: <56271@nixpkgs.nixlore.dev>
References: <56271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56271/commits/8ce858310e9f2b8a1fc4c902d2dc41604d41e588
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/squeezelite.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/squeezelite.nix b/nixos/modules/services/audio/squeezelite.nix
index ab2de179cfc3..05506f5bcc7a 100644
--- a/nixos/modules/services/audio/squeezelite.nix
+++ b/nixos/modules/services/audio/squeezelite.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
   dataDir = "/var/lib/squeezelite";
+  cfg = config.services.squeezelite;
 
 in {
 
