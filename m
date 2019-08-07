From: "Alex Guzman" <alex@guzman.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] [roon-server] make roon user a system user
Date: Wed, 07 Aug 2019 19:05:10 +0000
Message-ID: <66291.patch.6572b5e4a13f@nixpkgs.nixlore.dev>
In-Reply-To: <66291@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291/commits/6572b5e4a13f56d8ac1fb69a4b92fd65c8106eef
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/roon-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/roon-server.nix b/nixos/modules/services/audio/roon-server.nix
index 4e4e79694bfc..8c56634cb75c 100644
--- a/nixos/modules/services/audio/roon-server.nix
+++ b/nixos/modules/services/audio/roon-server.nix
@@ -63,6 +63,7 @@ in {
     };
     users.users = singleton {
       name = cfg.user;
+      isSystemUser = true;
       description = "Roon Server user";
       groups = [ cfg.group "audio" ];
     };
